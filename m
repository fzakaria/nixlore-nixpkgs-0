From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistralai: 1.10.1 -> 1.11.1
Date: Thu, 29 Jan 2026 19:25:50 +0000
Message-ID: <485112.c3819811138@nixpkgs.nixlore.dev>
In-Reply-To: <485112@nixpkgs.nixlore.dev>
References: <485112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485112#issuecomment-3819811138
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485112`
Commit: `71b8356afa8c17340e9a7e90754d998a1acc77d1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 14 packages built:

- mistral-vibe
- mistral-vibe.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.mistralai
- python313Packages.mistralai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python314Packages.mistralai
- python314Packages.mistralai.dist
- vllm
- vllm.dist

Error: `python3Packages.tensordict` doesn't build because of failing test not related to `python3Packages.mistralai`
https://github.com/NixOS/nixpkgs/pull/484032
```
error: Cannot build '/nix/store/230bryxjn8cdn7idjxfc6ryavhswbqsg-python3.13-tensordict-0.11.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8im99nb8lirzanv8ij3jww3ncbwgjlk9-python3.13-tensordict-0.11.0
         /nix/store/kyxa9kca02bxcls1xip46v9xz705d511-python3.13-tensordict-0.11.0-dist
       Last 25 log lines:
       > SKIPPED [1] test/test_tensordict.py:10411: no cuda or npu device detected
       > SKIPPED [1] test/test_tensordict.py:10440: no cuda or npu device detected
       > SKIPPED [1] test/test_tensordict.py:12178: a device is required.
       > SKIPPED [68] test/test_tensordict.py:12412: need --runslow option to run
       > SKIPPED [102] test/test_tensordict.py:12448: need --runslow option to run
       > SKIPPED [102] test/test_tensordict.py:12461: need --runslow option to run
       > SKIPPED [21] test/test_tensordict.py: need --runslow option to run
       > SKIPPED [17] test/test_tensordict.py:12517: functorch.dim could not be found
       > SKIPPED [10] test/test_tensordict.py:12569: functorch.dim could not be found
       > SKIPPED [2] test/test_tensordict.py:12622: functorch.dim could not be found
       > SKIPPED [16] test/test_tensordict.py:12762: need --runslow option to run
       > SKIPPED [2] test/test_tensordict.py:12822: need --runslow option to run
       > SKIPPED [8] test/test_tensordict.py:12836: need --runslow option to run
       > SKIPPED [6] test/test_tensordict.py:12885: need --runslow option to run
       > SKIPPED [20] test/test_tensordict.py:13383: need --runslow option to run
       > SKIPPED [6] test/test_tensordict.py:13615: need --runslow option to run
       > SKIPPED [1] test/test_tensordict.py:14185: Only runs on free-threading Python builds (3.13t+)
       > SKIPPED [3400] test/test_utils.py:99: index possibly incompatible with tensor shape.
       > SKIPPED [1158] test/test_utils.py:95: cannot have more than one ellipsis in an index.
       > SKIPPED [4] test/test_utils.py:112: Not enough dimensions in test tensor for this combination of parameters
       > FAILED test/test_tensordict.py::TestTensorDicts::test_save_load_memmap[td_with_non_tensor_and_metadata-device16] - AssertionError: assert 'a string!' == 'a metadata!'
       >
       >   - a metadata!
       >   + a string!
       > = 1 failed, 27693 passed, 5301 skipped, 8 deselected, 14 warnings in 173.92s (0:02:53) =
       For full logs, run:
         nix log /nix/store/230bryxjn8cdn7idjxfc6ryavhswbqsg-python3.13-tensordict-0.11.0.drv
error: Cannot build '/nix/store/v6pbymmwjfsqhg8689nxjlwj47h55p6b-python3.13-torchrl-0.11.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0adfwcbymrv5wxy49v1vk02dhz5m4hcy-python3.13-torchrl-0.11.0-dist
         /nix/store/h73byjw6hyxhzzq9gi46rkgw8bbs50fh-python3.13-torchrl-0.11.0
```
