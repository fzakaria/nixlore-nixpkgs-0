From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: duckstation
Date: Sat, 14 Feb 2026 14:29:45 +0000
Message-ID: <490402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490402
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs#duckstation --impure`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/1mh9208hwxfr4p06xzpqca5q3r16m25k-shaderc-duckstation-0.1-10413.drv' failed with exit code 2;
       last 25 log lines:
       > -- Installing: /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev/include/shaderc/visibility.h
       > -- Installing: /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev/include/shaderc/shaderc.h
       > -- Installing: /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev/include/shaderc/shaderc.hpp
       > -- Installing: /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/libshaderc_ds.so
       > -- Installing: /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/cmake/Shaderc/ShadercTargets.cmake
       > -- Installing: /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/cmake/Shaderc/ShadercTargets-release.cmake
       > -- Installing: /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/cmake/Shaderc/ShadercConfig.cmake
       > -- Installing: /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/cmake/Shaderc/ShadercConfigVersion.cmake
       > Running phase: fixupPhase
       > Moving /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/cmake to /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev/lib/cmake
       > shrinking RPATHs of ELF executables and libraries in /nix/store/i0dh98qzp4kplqnkvl69q149qzd76i12-shaderc-duckstation-0.1-10413
       > checking for references to /build/ in /nix/store/i0dh98qzp4kplqnkvl69q149qzd76i12-shaderc-duckstation-0.1-10413...
       > patching script interpreter paths in /nix/store/i0dh98qzp4kplqnkvl69q149qzd76i12-shaderc-duckstation-0.1-10413
       > shrinking RPATHs of ELF executables and libraries in /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib
       > shrinking /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib/libshaderc_ds.so
       > checking for references to /build/ in /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib...
       > patching script interpreter paths in /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib
       > stripping (with command strip and flags -S -p) in  /nix/store/6avsdmjxkig2m1gm6x2cvbxajz7633kx-shaderc-duckstation-0.1-10413-lib/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev
       > checking for references to /build/ in /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev...
       > patching script interpreter paths in /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev
       > stripping (with command strip and flags -S -p) in  /nix/store/wrqnnk9zcr9zcsyzw8bwm2i7h7zwxvyf-shaderc-duckstation-0.1-10413-dev/lib
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > versionCheckHook: /nix/store/i0dh98qzp4kplqnkvl69q149qzd76i12-shaderc-duckstation-0.1-10413/bin/glslc was not found, or is not an executable
       For full logs, run:
             nix log /nix/store/1mh9208hwxfr4p06xzpqca5q3r16m25k-shaderc-duckstation-0.1-10413.drv
error: 1 dependencies of derivation '/nix/store/b3b4l4n9iwq58l19gw1ii8hw4icdhgs0-duckstation-0.1-10413.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7-zen1, NixOS, 26.05 (Yarara), 26.05.20260203.e6eae2e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/66xrw0yirk3zkyaj231j1myalg6mqf3p-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/iy6ydn582qgi9zqadqlijci1airab53y-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/sw7v4ls1qln4ybs8xxmcg3yn7zbdvxrq-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azm88nn29hmfnrrmh1rv0wp32a7kvwmd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/yspm41avnsc4gr8cjamkv0cf10i3spsi-source`


### Notify maintainers

@matteo-pacini 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490402
