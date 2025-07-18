From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: darktable
Date: Fri, 18 Jul 2025 20:58:29 +0000
Message-ID: <426487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426487
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

install darktable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302527540

### Relevant log output

```console
error: builder for '/nix/store/335bmjxybjj4cil70ypyq3n137vxw422-darktable-5.2.0.drv' failed with exit code 1;
┃        last 25 log lines:
┃        >   Imported target "avif" includes non-existent path
┃        >
┃        >     "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"
┃        >
┃        >   in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:
┃        >
┃        >   * The path was deleted, renamed, or moved to another location.
┃        >
┃        >   * An install or uninstall procedure did not complete successfully.
┃        >
┃        >   * The installation package was faulty and references files it does not
┃        >   provide.
┃        >
┃        >
┃        >
┃        > -- Generating done (2.0s)
┃        > CMake Warning:
┃        >   Manually-specified variables were not used by the project:
┃        >
┃        >     BUILD_USERMANUAL
┃        >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
┃        >     CMAKE_POLICY_DEFAULT_CMP0025
┃        >
┃        >
┃        > CMake Generate step failed.  Build files cannot be regenerated correctly.
┃        For full logs, run 'nix log /nix/store/335bmjxybjj4cil70ypyq3n137vxw422-darktable-5.2.0.drv'.
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/soliprem/.config/nix/nix.conf:/home/soliprem/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/soliprem/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/soliprem/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/soliprem/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/soliprem/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1gdkx2ppnfdi23ik1z6073qn9rradma8-lix-2.94.0-dev-pre20250707-fc3261c/share`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers


@flosse @mrVanDalo @paperdigits @freyacodes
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
GitHub: https://github.com/NixOS/nixpkgs/issues/426487
