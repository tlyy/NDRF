# for i in 1 2 3; do
#     for game in Kangaroo; do
#         python -m bbf.train \
#                 --agent=ndrf \
#                 --gin_files=bbf/configs/BBF.gin \
#                 --base_dir=exp/ndrf/$game/$i \
#                 --gin_bindings="DataEfficientAtariRunner.game_name = '$game'" \
#                 --gin_bindings="BBFAgent.dead_neuron_threshold = 0.2"

#     done
# done



export MUJOCO_GL=osmesa
for i in 1; do
    for game in cheetah-run cartpole-swingup reacher-easy finger-spin ball_in_cup-catch walker-walk; do
        python -m continuous_control.train \
                --save_dir=exp_con/train/$game/$i \
                --env_name $game \
                --max_steps 100000 \
                --resets \
                --reset_interval 20000 \
                --ndrf \
                --threshold 0.025 \
                --rsp_weight 0.5
    done
done