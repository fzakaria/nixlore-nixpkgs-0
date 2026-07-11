From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: input-remapper
Date: Sat, 11 Jul 2026 10:49:28 +0000
Message-ID: <540703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540703
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nh os boot ~/nixos-cfg --accept-flake-config --update`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/337164038

### Relevant log output
```console
input-remapper> Did not find version 2.2.0 in the output of the command /nix/store/s9f09qklqrc9b75yvmww6lr12jq8f1r8-input-remapper-2.2.0/bin/input-remapper-control --version
input-remapper> Could not figure out the version
input-remapper> Traceback (most recent call last):
input-remapper>   File "{{storeDir}}/bin/.input-remapper-control-wrapped", line 47, in <module>
input-remapper>     from inputremapper.bin.input_remapper_control import InputRemapperControlBin
input-remapper>   File "{{storeDir}}/lib/python3.14/site-packages/inputremapper/bin/input_remapper_control.py", line 36, in <module>
input-remapper>     from inputremapper.configs.migrations import Migrations
input-remapper>   File "{{storeDir}}/lib/python3.14/site-packages/inputremapper/configs/migrations.py", line 48, in <module>
input-remapper>     from packaging import version
input-remapper> ModuleNotFoundError: No module named 'packaging'
input-remapper> Did not find version 2.2.0 in the output of the command /nix/store/s9f09qklqrc9b75yvmww6lr12jq8f1r8-input-remapper-2.2.0/bin/input-remapper-control --help
input-remapper> Could not figure out the version
input-remapper> Traceback (most recent call last):
input-remapper>   File "{{storeDir}}/bin/.input-remapper-control-wrapped", line 47, in <module>
input-remapper>     from inputremapper.bin.input_remapper_control import InputRemapperControlBin
input-remapper>   File "{{storeDir}}/lib/python3.14/site-packages/inputremapper/bin/input_remapper_control.py", line 36, in <module>
input-remapper>     from inputremapper.configs.migrations import Migrations
input-remapper>   File "{{storeDir}}/lib/python3.14/site-packages/inputremapper/configs/migrations.py", line 48, in <module>
input-remapper>     from packaging import version
input-remapper> ModuleNotFoundError: No module named 'packaging'
error: Cannot build '/nix/store/vx9n4c2z2b7794r26brxj1zkyfwdy60m-input-remapper-2.2.0.drv'.
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540703
