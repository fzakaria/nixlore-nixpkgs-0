From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Mon, 28 Jul 2025 16:57:53 +0000
Message-ID: <429117.c3128152939@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3128152939
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429117`
Commit: `3196b2465e6809cc8215ab52a6ab5b210092e202`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)

---

Error logs: `aarch64-linux`

vllm
<pre>    cmd_obj.run()
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
    self.distribution.run_command(command)
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/dist.py", line 1102, in run_command
    super().run_command(command)
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
  File "<string>", line 278, in run
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 96, in run
    _build_ext.run(self)
  File "/nix/store/zvk1w5xrv2ap8a343x3gh62195wly82k-python3.12-setuptools-80.7.1/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 368, in run
    self.build_extensions()
  File "<string>", line 252, in build_extensions
  File "/nix/store/4k1n9qx7di8k7p2fq14phwhw9bzdfzki-python3-3.12.11/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cmake', '--build', '.', '-j=20', '--target=_C']' returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
