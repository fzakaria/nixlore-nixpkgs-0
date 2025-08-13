From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.asyncssh: 2.20.0 -> 2.21.0
Date: Wed, 13 Aug 2025 10:59:59 +0000
Message-ID: <433344.c3183320324@nixpkgs.nixlore.dev>
In-Reply-To: <433344@nixpkgs.nixlore.dev>
References: <433344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433344#issuecomment-3183320324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433344`
Commit: `d692a6b881978bb75da1bf16a5fa82e240a80bd3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.mmcv
- python312Packages.mmcv.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist

  :white_check_mark: 47 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- home-assistant-component-tests.asuswrt
- python312Packages.aioasuswrt
- python312Packages.aioasuswrt.dist
- python312Packages.asyncssh
- python312Packages.asyncssh.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-ssh
- python312Packages.dvc-ssh.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python312Packages.sshfs
- python312Packages.sshfs.dist
- python313Packages.aioasuswrt
- python313Packages.aioasuswrt.dist
- python313Packages.asyncssh
- python313Packages.asyncssh.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-ssh
- python313Packages.dvc-ssh.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.sshfs
- python313Packages.sshfs.dist

---

Error logs: `x86_64-linux`

python312Packages.mmcv
<pre>  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 1010, in build_extensions
    build_ext.build_extensions(self)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 484, in build_extensions
    self._build_extensions_serial()
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 510, in _build_extensions_serial
    self.build_extension(ext)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 261, in build_extension
    _build_ext.build_extension(self, ext)
  File "/nix/store/5jkw5dxdv41mjmqgh7nn643hlby6w7vs-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 565, in build_extension
    objects = self.compiler.compile(
              ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 815, in unix_wrap_ninja_compile
    _write_ninja_file_and_compile_objects(
  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
  File "/nix/store/zmzn9r6i0gz0wyzjpyy25in6cwdhp110-python3.12-torch-2.7.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.mmcv
<pre>    ...<11 lines>...
        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2159, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...<2 lines>...
        # that failed to build but there isn't a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix='Error compiling objects for extension')
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/npf3qpq8w7mk21l0af6jk5m62wk0nbcg-python3.13-torch-2.7.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py", line 2522, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
