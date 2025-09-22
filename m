From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Mon, 22 Sep 2025 17:48:35 +0000
Message-ID: <445155.c3320478435@nixpkgs.nixlore.dev>
In-Reply-To: <445155@nixpkgs.nixlore.dev>
References: <445155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445155#issuecomment-3320478435
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445155`
Commit: [`1c26cb23cf046ba44eed8731b7ce1181f8da14b3`](https://github.com/NixOS/nixpkgs/commit/1c26cb23cf046ba44eed8731b7ce1181f8da14b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c26cb23cf046ba44eed8731b7ce1181f8da14b3..pull/445155/head))
Merge: [`73f580df8562699575afa37fafc32a0637f543f9`](https://github.com/NixOS/nixpkgs/commit/73f580df8562699575afa37fafc32a0637f543f9)

Logs: https://github.com/osbm/nixpkgs-review-gha/actions/runs/17923046952

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---

Error logs: `aarch64-linux`

python312Packages.onnxsim
<pre>shrinking /nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36/lib/python3.12/site-packages/onnxsim/onnxsim_cpp2py_export.cpython-312-aarch64-linux-gnu.so
checking for references to /build/ in /nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36...
patching script interpreter paths in /nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36
stripping (with command strip and flags -S -p) in  /nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36/lib /nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/bwvlzp2snhn56laqa1r4hj2z6r1byzi6-python3.12-onnxsim-0.4.36-dist
checking for references to /build/ in /nix/store/bwvlzp2snhn56laqa1r4hj2z6r1byzi6-python3.12-onnxsim-0.4.36-dist...
patching script interpreter paths in /nix/store/bwvlzp2snhn56laqa1r4hj2z6r1byzi6-python3.12-onnxsim-0.4.36-dist
Rewriting #!/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/bin/python3.12 to #!/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11
wrapping `/nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36/bin/onnxsim&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.4.36 in the output of the command /nix/store/xcxjjir8f6hiz6yxb0cb1381fz3hf15l-python3.12-onnxsim-0.4.36/bin/onnxsim -v
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.</pre>

python313Packages.onnxsim
<pre>shrinking /nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36/lib/python3.13/site-packages/onnxsim/onnxsim_cpp2py_export.cpython-313-aarch64-linux-gnu.so
checking for references to /build/ in /nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36...
patching script interpreter paths in /nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36
stripping (with command strip and flags -S -p) in  /nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36/lib /nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/j576hdkrbjy0bd2784ldf1zwmlvi56mc-python3.13-onnxsim-0.4.36-dist
checking for references to /build/ in /nix/store/j576hdkrbjy0bd2784ldf1zwmlvi56mc-python3.13-onnxsim-0.4.36-dist...
patching script interpreter paths in /nix/store/j576hdkrbjy0bd2784ldf1zwmlvi56mc-python3.13-onnxsim-0.4.36-dist
Rewriting #!/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13 to #!/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7
wrapping `/nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36/bin/onnxsim&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.4.36 in the output of the command /nix/store/n0klp4zy4bdd69q60pvfgpm0hn0vb6lp-python3.13-onnxsim-0.4.36/bin/onnxsim -v
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.onnxsim
- python312Packages.onnxsim.dist
- python313Packages.onnxsim
- python313Packages.onnxsim.dist
