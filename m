From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: run build-platform tools in patch hooks and src.postFetch
Date: Thu, 03 Dec 2026 17:53:33 +0000
Message-ID: <596821.c7387236081@nixpkgs.nixlore.dev>
In-Reply-To: <596821@nixpkgs.nixlore.dev>
References: <596821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596821#issuecomment-7387236081
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596821 --extra-nixpkgs-config '{ allowBroken = false; }'`
Commit: `74fe857665718e59824fd39bf53900427e9efa38`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- ghost
- project-graph
- python313Packages.mip
- python313Packages.pex-entysec
- python313Packages.torchrl
- python314Packages.mip
- python314Packages.pex-entysec

  :white_check_mark: 58 packages built:

- actual-client
- actual-server
- cinny-desktop
- epson-escpr
- gxkb
- minari
- owmods-gui
- python313Packages.ale-py
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.brax
- python313Packages.clu
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flaxlib
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.manuf
- python313Packages.minari
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.waymax
- python314Packages.ale-py
- python314Packages.ax-platform
- python314Packages.bambi
- python314Packages.botorch
- python314Packages.brax
- python314Packages.evosax
- python314Packages.flax
- python314Packages.flaxlib
- python314Packages.flowjax
- python314Packages.gymnasium
- python314Packages.lerobot
- python314Packages.manuf
- python314Packages.minari
- python314Packages.numpyro
- python314Packages.nutpie
- python314Packages.optuna-dashboard
- python314Packages.pettingzoo
- python314Packages.shimmy
- python314Packages.skrl
- python314Packages.stable-baselines3
- python314Packages.syne-tune
- python314Packages.tianshou
- python314Packages.vmas
- ttnn-visualizer
- zammad
- zxtune

---

Error logs: `x86_64-linux`

project-graph
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing tauriInstallHook
Finished tauriInstallHook
Running phase: tauriFixupHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;tauriFixupHook&quot; }
Executing tauriFixupHook
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Wrapping program &#x27;/nix/store/kdmg84v1qwhzhns1g9b0snp2izm4mvnj-project-graph-3.0.8/bin/project-graph&#x27;
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:72:6: error: #error --prefix XDG_DATA_DIRS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>

python313Packages.mip
<pre>adding &#x27;mip/highs.py&#x27;
adding &#x27;mip/lists.py&#x27;
adding &#x27;mip/log.py&#x27;
adding &#x27;mip/model.py&#x27;
adding &#x27;mip/ndarray.py&#x27;
adding &#x27;mip/solver.py&#x27;
adding &#x27;mip-1.17.6.dist-info/licenses/LICENSE&#x27;
adding &#x27;mip-1.17.6.dist-info/METADATA&#x27;
adding &#x27;mip-1.17.6.dist-info/WHEEL&#x27;
adding &#x27;mip-1.17.6.dist-info/top_level.txt&#x27;
adding &#x27;mip-1.17.6.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mip-1.17.6-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mip-1.17.6-py3-none-any.whl
  - cbcbox not installed</pre>

python313Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/craaizykagv629r92lmj5azv7wz986py-python3.13-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/craaizykagv629r92lmj5azv7wz986py-python3.13-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/craaizykagv629r92lmj5azv7wz986py-python3.13-pex-entysec-1.0.0-unstable-2024-10-13/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pex
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for pex-entysec
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python313Packages.torchrl
<pre>XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[PrioritizedSliceSamplerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[QValueModelConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[R3MTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RandomCropTensorDictConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RemoveEmptySpecsConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RenameTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[Reward2GoTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[RewardSumConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SMACv2EnvConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SelectTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SignTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SliceSamplerWithoutReplacementConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[SqueezeTransformConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StackConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[StorageConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictModuleConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
XFAIL test/test_configs.py::TestConfigClassParity::test_wrapped_class_kwargs_have_config_fields[TensorDictPrimerConfig] - pre-existing config/class kwarg-parity gap; see CLAUDE.md section 14 (run with -rx for the missing kwargs)
FAILED test/modules/test_rnn.py::TestLSTMModule::test_recurrent_state_at_traj_end[1-False] - AssertionError: Tensor-likes are not close!
FAILED test/modules/test_rnn.py::TestLSTMModule::test_recurrent_state_at_traj_end[2-False] - AssertionError: Tensor-likes are not close!
= 2 failed, 25570 passed, 3510 skipped, 69 xfailed, 44279 warnings, 11 rerun in 1402.22s (0:23:22) =</pre>

python314Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/5pjybzlvr0pl0mjnwq7szkwqsar9rpsb-python3.14-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/5pjybzlvr0pl0mjnwq7szkwqsar9rpsb-python3.14-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/5pjybzlvr0pl0mjnwq7szkwqsar9rpsb-python3.14-pex-entysec-1.0.0-unstable-2024-10-13/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pex
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for pex-entysec
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

I don't think any of the failures are caused by this PR:
- `ghost` fails on master because its dependency `python314Packages.pex-entysec` fails (https://hydra.nixos.org/build/354491289)
- `project-graph` https://hydra.nixos.org/build/355698944/log
- `python313Packages.mip` https://hydra.nixos.org/build/354598014/log
- `python314Packages.mip` https://hydra.nixos.org/build/354631895/log
- `python313Packages.pex-entysec` https://hydra.nixos.org/build/354601938/log
- `python314Packages.pex-entysec` https://hydra.nixos.org/build/354635807/log
- `python313Packages.torchrl` builds on master (https://hydra.nixos.org/build/355964349). The failing tests seems to be flaky.
