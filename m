From: "ak4nv" <ak4nv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tela-icon-circle-theme: build failed
Date: Thu, 08 Oct 2026 19:57:48 +0000
Message-ID: <571849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571849
X-GitHub-Login: ak4nv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fybz9f1yw6wsskjyvbs7xwzpwa64008f-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in install.sh
install.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/jnyfsf2mp08d1xyz2m72ic2vz2kcx0sd-bash-5.3p9/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Installing 'Tela-circle'...
gtk-update-icon-cache: Cache file created successfully.
Installing 'Tela-circle-light'...
gtk-update-icon-cache: Cache file created successfully.
Installing 'Tela-circle-dark'...
gtk-update-icon-cache: Cache file created successfully.
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Symlinking parent icon themes...
  theme: Tela-circle-dark
    parent: hicolor	-> /nix/store/ksc280gm18kc0kg3l3qyr3as2vcrzygd-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: Adwaita	-> /nix/store/gg3mgbsb3ad1pvcjwcrbgsknv8jswqqp-adwaita-icon-theme-50.0/share/icons/Adwaita
    parent: breeze	-> /nix/store/ck35vadaf9wz9idnq8j68pqlf5a5m84q-breeze-icons-6.26.0/share/icons/breeze
  theme: Tela-circle-light
    parent: hicolor	-> /nix/store/ksc280gm18kc0kg3l3qyr3as2vcrzygd-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: Adwaita	-> /nix/store/gg3mgbsb3ad1pvcjwcrbgsknv8jswqqp-adwaita-icon-theme-50.0/share/icons/Adwaita
    parent: breeze	-> /nix/store/ck35vadaf9wz9idnq8j68pqlf5a5m84q-breeze-icons-6.26.0/share/icons/breeze
  theme: Tela-circle
    parent: hicolor	-> /nix/store/ksc280gm18kc0kg3l3qyr3as2vcrzygd-hicolor-icon-theme-0.18/share/icons/hicolor
    parent: Adwaita	-> /nix/store/gg3mgbsb3ad1pvcjwcrbgsknv8jswqqp-adwaita-icon-theme-50.0/share/icons/Adwaita
    parent: breeze	-> /nix/store/ck35vadaf9wz9idnq8j68pqlf5a5m84q-breeze-icons-6.26.0/share/icons/breeze
checking for references to /build/ in /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07...
patching script interpreter paths in /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07
ERROR: noBrokenSymlinks: the symlink /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07/share/icons/Tela-circle-dark/symbolic/apps/xsi-addon-symbolic.svg points to a missing target: /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07/share/icons/Tela-circle-dark/symbolic/apps/application-x-addon-symbolic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07/share/icons/Tela-circle/scalable/apps/org.xfce.appfinder.svg points to a missing target: /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07/share/icons/Tela-circle/scalable/apps/edit-find.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07/share/icons/Tela-circle/symbolic/apps/xsi-addon-symbolic.svg points to a missing target: /nix/store/nvavydlhr5kylb41hl6ycjhy8jisi816-tela-circle-icon-theme-2026-07-07/share/icons/Tela-circle/symbolic/apps/application-x-addon-symbolic.svg
ERROR: noBrokenSymlinks: found 3 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks

### Steps to reproduce

Installed as usual via flakes

### Expected behaviour

Build a package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.05 (Yarara), 26.05.20261008.7c8764b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/jcz1yfn2nm7ncqzzz414jzv0770g9sf9-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571849
