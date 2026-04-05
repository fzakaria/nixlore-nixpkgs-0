From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vllm
Date: Sun, 05 Apr 2026 17:38:05 +0000
Message-ID: <507010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507010
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- use unstable-small
- nix run nixpkgs#vllm

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325800987/nixlog/1

### Relevant log output
```console
error: Cannot build '/nix/store/xdhqdjz4dkv7yk99bw040jn7y8nysqrb-python3.13-vllm-0.16.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bn9362186086lvm1rzrx6i37lld8pks2-python3.13-vllm-0.16.0
         /nix/store/wshpmqca6in4xram9ynny3g3bmghb3is-python3.13-vllm-0.16.0-dist
       Last 25 log lines:
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build.py", line 135, in run
       >     self.run_command(cmd_name)
       >     ~~~~~~~~~~~~~~~~^^^^^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py", line 357, in run_command
       >     self.distribution.run_command(command)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py", line 1107, in run_command
       >     super().run_command(command)
       >     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
       >     cmd_obj.run()
       >     ~~~~~~~~~~~^^
       >   File "<string>", line 370, in run
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py", line 97, in run
       >     _build_ext.run(self)
       >     ~~~~~~~~~~~~~~^^^^^^
       >   File "/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py", line 368, in run
       >     self.build_extensions()
       >     ~~~~~~~~~~~~~~~~~~~~~^^
       >   File "<string>", line 339, in build_extensions
       >   File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py", line 419, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['cmake', '--build', '.', '-j=16', '--target=_C']' returned non-zero exit status 1.
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/xdhqdjz4dkv7yk99bw040jn7y8nysqrb-python3.13-vllm-0.16.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260405.ff2af6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - nixpkgs: `/nix/store/vi63l58mflnlabxypl8m2q4sfpq258ww-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507010
