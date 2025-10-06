From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Mon, 06 Oct 2025 13:30:40 +0000
Message-ID: <445155.c3371669044@nixpkgs.nixlore.dev>
In-Reply-To: <445155@nixpkgs.nixlore.dev>
References: <445155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445155#issuecomment-3371669044
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445155`
Commit: [`72de354de19098f3d44dca3010b73c69ac44567b`](https://github.com/NixOS/nixpkgs/commit/72de354de19098f3d44dca3010b73c69ac44567b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72de354de19098f3d44dca3010b73c69ac44567b..pull/445155/head))
Merge: [`7bf6f0b7313afb4f78347a7b2fa46699383f8847`](https://github.com/NixOS/nixpkgs/commit/7bf6f0b7313afb4f78347a7b2fa46699383f8847)

Logs: https://github.com/osbm/nixpkgs-review-gha/actions/runs/18281722758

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
<pre>shrinking /nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36/lib/python3.12/site-packages/onnxsim/onnxsim_cpp2py_export.cpython-312-aarch64-linux-gnu.so
checking for references to /build/ in /nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36...
patching script interpreter paths in /nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36
stripping (with command strip and flags -S -p) in  /nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36/lib /nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/cbl53zyhyhx1hksv2j0r9rzj8bn9gqxg-python3.12-onnxsim-0.4.36-dist
checking for references to /build/ in /nix/store/cbl53zyhyhx1hksv2j0r9rzj8bn9gqxg-python3.12-onnxsim-0.4.36-dist...
patching script interpreter paths in /nix/store/cbl53zyhyhx1hksv2j0r9rzj8bn9gqxg-python3.12-onnxsim-0.4.36-dist
Rewriting #!/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11/bin/python3.12 to #!/nix/store/n9fq90ybwm7flzhswka4i8siss56g4hq-python3-3.12.11
wrapping `/nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36/bin/onnxsim&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.4.36 in the output of the command /nix/store/bxw69j3px2fbr7ibknhinhy9xsrny2ga-python3.12-onnxsim-0.4.36/bin/onnxsim -v
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
terminate called after throwing an instance of &#x27;onnxruntime::OnnxRuntimeException&#x27;
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:371 static const onnxruntime::logging::Logger&amp; onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.</pre>

python313Packages.onnxsim
<pre>shrinking /nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36/lib/python3.13/site-packages/onnxsim/onnxsim_cpp2py_export.cpython-313-aarch64-linux-gnu.so
checking for references to /build/ in /nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36...
patching script interpreter paths in /nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36
stripping (with command strip and flags -S -p) in  /nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36/lib /nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/27h087zqa2pd1mdzm65f7s5lnr9v1m3q-python3.13-onnxsim-0.4.36-dist
checking for references to /build/ in /nix/store/27h087zqa2pd1mdzm65f7s5lnr9v1m3q-python3.13-onnxsim-0.4.36-dist...
patching script interpreter paths in /nix/store/27h087zqa2pd1mdzm65f7s5lnr9v1m3q-python3.13-onnxsim-0.4.36-dist
Rewriting #!/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7/bin/python3.13 to #!/nix/store/jj007xqxislbfphgwsiirsyxyif0dgss-python3-3.13.7
wrapping `/nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36/bin/onnxsim&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.4.36 in the output of the command /nix/store/2fflkms2qrv4w7qqg938vz4v1qrpaxp8-python3.13-onnxsim-0.4.36/bin/onnxsim -v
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
