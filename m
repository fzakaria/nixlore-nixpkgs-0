From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.20 -> 0.11.21
Date: Fri, 08 Aug 2025 06:12:27 +0000
Message-ID: <431842.c3166691808@nixpkgs.nixlore.dev>
In-Reply-To: <431842@nixpkgs.nixlore.dev>
References: <431842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431842#issuecomment-3166691808
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431842`
Commit: `9be39ea676dca543cb7fa7df8e2665225007b993`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.waymax
- python312Packages.waymax.dist

  :white_check_mark: 52 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---

Error logs: `x86_64-linux`

python312Packages.waymax
<pre>
waymax/agents/actor_core_test.py ..s                                     [  0%]
waymax/agents/constant_speed_test.py ..s                                 [  1%]
waymax/agents/expert_test.py ..s                                         [  2%]
waymax/agents/sim_agent_test.py .s                                       [  3%]
waymax/agents/waypoint_following_agent_test.py ....s.......s.s           [  7%]
waymax/dataloader/dataloader_utils_test.py ...s                          [  8%]
waymax/dataloader/womd_dataloader_test.py ...s..                         [ 10%]
waymax/dataloader/womd_factories_test.py .........s........              [ 15%]
waymax/datatypes/array_test.py .............s..                          [ 19%]
waymax/datatypes/object_state_test.py ......s.................           [ 26%]
waymax/datatypes/observation_test.py ..FF......s....                     [ 30%]
waymax/datatypes/operations_test.py ..............s.                     [ 35%]
waymax/datatypes/roadgraph_test.py .........s.                           [ 38%]
waymax/datatypes/route_test.py ....s                                     [ 39%]
waymax/datatypes/simulator_state_test.py ..s                             [ 40%]
waymax/datatypes/traffic_lights_test.py s...                             [ 41%]
waymax/dynamics/abstract_dynamics_test.py ...s....                       [ 44%]
waymax/dynamics/bicycle_model_test.py ........s..s                       [ 47%]
waymax/dynamics/delta_test.py /nix/store/vf6ykalg0h0xjrg4f0cjg2krp8h82iqm-pytest-check-hook/nix-support/setup-hook: line 23:   547 Killed                     /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>
