From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hplip
Date: Sat, 17 Oct 2026 15:44:02 +0000
Message-ID: <575306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575306
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Building the package normally on `nixpkgs/master` fails.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.hplip.x86_64-linux

### Relevant log output
```console
chmod 700 /nix/store/vmdak2kkgm1b468grnpnxis1hfvq0h1f-hplip-3.26.4/lib/cups/backend/hp
make[2]: Leaving directory '/build/hplip-3.26.4'
make[1]: Leaving directory '/build/hplip-3.26.4'
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: qtOwnPathsHook
Running phase: dropIconThemeCache
Running phase: fixupPhase
patching `/nix/store/vmdak2kkgm1b468grnpnxis1hfvq0h1f-hplip-3.26.4/share/hplip/align.py'...
wrapping `/nix/store/vmdak2kkgm1b468grnpnxis1hfvq0h1f-hplip-3.26.4/bin/hp-align'...
<stdin>: In function ‘main’:
<stdin>:71:6: error: #error makeCWrapper: Unknown argument /nix/store/bdcrfw0n3wxfja31n4ivwl6q81bhzjq7-dconf-0.49.0-lib/lib/gio/modules
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261016.568c0f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mitchell/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mitchell/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mitchell/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mitchell/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/pylsnh7di4gwhqznd6ws15kgrdn3qmsf-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/88alw4b7chp87yws1k91fwlj985i6rj3-lix-2.96.0/share`
 - nixpkgs: `/nix/store/77r7hm1nfr3wal9wwd1wfbgyvjy5g8cp-s8v2p9m1g7h8izj5fhxzq2cv3dmv08k6-source`

### Notify maintainers

@ttuegel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575306
