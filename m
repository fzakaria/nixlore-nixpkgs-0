From: "jelni" <jelni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-trezor
Date: Sat, 25 Oct 2025 13:08:47 +0000
Message-ID: <455538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455538
X-GitHub-Login: jelni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

run `NIXPKGS_ALLOW_INSECURE=1 nix run github:nixos/nixpkgs#python313Packages.trezor --impure`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/311210123

### Relevant log output
```console
error: builder for '/nix/store/w1pabnnww6krvpbz81i5xs6wy2y2xg3a-python3.13-trezor-0.13.10.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'trezorlib/firmware/legacy.py'
       > adding 'trezorlib/firmware/models.py'
       > adding 'trezorlib/firmware/util.py'
       > adding 'trezorlib/firmware/vendor.py'
       > adding 'trezorlib/qt/__init__.py'
       > adding 'trezorlib/qt/pinmatrix.py'
       > adding 'trezorlib/transport/__init__.py'
       > adding 'trezorlib/transport/bridge.py'
       > adding 'trezorlib/transport/hid.py'
       > adding 'trezorlib/transport/protocol.py'
       > adding 'trezorlib/transport/udp.py'
       > adding 'trezorlib/transport/webusb.py'
       > adding 'trezor-0.13.10.dist-info/METADATA'
       > adding 'trezor-0.13.10.dist-info/WHEEL'
       > adding 'trezor-0.13.10.dist-info/entry_points.txt'
       > adding 'trezor-0.13.10.dist-info/top_level.txt'
       > adding 'trezor-0.13.10.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built trezor-0.13.10-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for trezor-0.13.10-py3-none-any.whl
       >   - click<8.2,>=7 not satisfied by version 8.2.1
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250914.eafcebd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251022-dev_253ed1c
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/h3kk1353iq1msxr8s3lha1iac7icsqy2-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/16j5cs5d7knrhl1dl4gp4k8rvzdlrz5v-lix-2.94.0-pre20251022-dev_253ed1c/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/9q10r6qhykc9654b82nx511wpn4dxl11-source`

### Notify maintainers

@np @prusnak @mmahut

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455538
