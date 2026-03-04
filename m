From: "tohmais" <tohmais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: parallel-launcher
Date: Wed, 04 Mar 2026 17:52:57 +0000
Message-ID: <496624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496624
X-GitHub-Login: tohmais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `nix build nixpkgs#parallel-launcher`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322162743

### Relevant log output

```console
Running phase: qtPreHook
Running phase: qmakePrePhase
Running phase: unpackPhase
unpacking source archive /nix/store/ls9kc1rpq1n9ai4pmm20mjmpi6m9d0r8-source
source root is source
Running phase: patchPhase
applying patch /nix/store/i5h15f00sfwnnmmy4h3nl0y7qlhl35fg-fix-paths.patch
patching file src/core/retroarch.cpp
patching file src/main.cpp
patching file src/plugins/discord-plugin.cpp
patching file src/polyfill/base-directory.cpp
applying patch /nix/store/a15vhx3qxj0vi9ia33a45mmk5b0cj52v-fix-version-checks.patch
patching file src/core/updates.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
WARNING: Could not find qmake spec 'default'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260303.8c809a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/callum/.config/nix/nix.conf:/nix/store/s2k6m7q300sgb4mf9xkjh5xl1jmms6zq-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/callum/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/callum/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/callum/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/callum/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - nixpkgs: `/nix/store/affmc6lhad8f6q3iaa3iydcdjwr8lwgp-source`

### Notify maintainers

@WheelsForReals 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496624
