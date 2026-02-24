From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli: no module named 'azure.mgmt.web.v2024_11_01'
Date: Tue, 24 Feb 2026 16:55:10 +0000
Message-ID: <493712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493712
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Cannot build azure-cli package.

### Steps to reproduce

Include `pkgs.azure-cli` package.

### Expected behaviour

Package can be built and installed.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/9xgghf3mizxrwdf4s2all33qh0vd3jmq-python3.13-azure-cli-2.81.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6cmvzjzkdylk33dldx06z167sa744r96-python3.13-azure-cli-2.81.0-dist
         /nix/store/zj23sic9nwvbvyv1fc3df5ivi42ncng8-python3.13-azure-cli-2.81.0
       Last 25 log lines:
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/c3jddixqrwap90rnmx652ymwwlvwf37r-python3.13-azure-cli-core-2.81.0/lib/python3.13/site-packages/azure/cli/core/__init__.py", line 549, in load_arguments
       >     cmd.load_arguments()  # this loads the arguments via reflection
       >     ~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/c3jddixqrwap90rnmx652ymwwlvwf37r-python3.13-azure-cli-core-2.81.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 321, in load_arguments
       >     super().load_arguments()
       >     ~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/1vdifsj4pxc194frjwmvi0qbqlk1hm5x-python3.13-knack-0.13.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
       >     cmd_args = self.arguments_loader()
       >   File "/nix/store/c3jddixqrwap90rnmx652ymwwlvwf37r-python3.13-azure-cli-core-2.81.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 124, in arguments_loader
       >     op = self.get_op_handler(self.op_path)
       >   File "/nix/store/c3jddixqrwap90rnmx652ymwwlvwf37r-python3.13-azure-cli-core-2.81.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
       >     handler = import_module(mod_to_import)
       >   File "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'azure.mgmt.web.v2024_11_01'
       > To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
       For full logs, run:
         nix log /nix/store/9xgghf3mizxrwdf4s2all33qh0vd3jmq-python3.13-azure-cli-2.81.0.drv
```
### Additional context

_No response_

### System metadata
```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/00k5v1i44s1dqjryvq6q414rnha8x6ld-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493712
