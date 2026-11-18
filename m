From: "ivyrs" <ivyrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: grimmory (grimmory-frontend-deps)
Date: Wed, 18 Nov 2026 20:43:18 +0000
Message-ID: <590064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590064
X-GitHub-Login: ivyrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build on latest nixpkgs-unstable

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/353477998

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/96ia9nh97inqzazdxfc2h3lbdhkbf0g5-grimmory-frontend-pnpm-deps.drv':
           likely URL: (unknown)
            specified: sha256-wOldjA3z+KknkGjLJKz4J0ddWnP3DN/x6jSVuKgI35I=
                  got: sha256-a8uiK/tkzPUPHycjVZ6UVAozfBGDz5o2ipYpG3TmR1o=
        expected path: /nix/store/z1xz0a1g8bgk495zlb7pw7vc78xv2vgp-grimmory-frontend-pnpm-deps
             got path: /nix/store/yndw7mwghrhy1lvc8ydkhcy8gh280x4w-grimmory-frontend-pnpm-deps
error: 1 dependencies of derivation '/nix/store/kyiaaaf5y0fg0qzsaf3hsygdkbwg8ww6-grimmory-frontend-3.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hs3jwn1qzpq15jzvmhpcvszri82gnjx7-grimmory-3.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sfagqkj89vsasn01bb96wbsv5kp5vzxa-unit-script-grimmory-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/583q2pm8zfa62f3sivs89x5ici3zqi3c-unit-grimmory.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aclvl1fm8mvlg1lmkxiqas1f8y12gzy1-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a42yswwhwhkjvs8q8frv50afa7gmk0zy-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f8hfvqrick99wmrrr6fx7yza3dp4d6d7-nixos-system-elm-26.05.20261015.26f4107.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y611x17plgnnr7s9s8dx7k10hb3ns9b6-activate.drv' failed to build
error (ignored): error: failed to read compressed data (Truncated zstd input)
error (ignored): error: failed to read compressed data (Truncated zstd input)
error: 1 dependencies of derivation '/nix/store/33zwd4kb5h9wfcm0shwgb40jviczzwxv-activatable-nixos-system-elm-26.05.20261015.26f4107.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.20261015.26f4107`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ivy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ivy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ivy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ivy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jv75zq7wlsgbp1bi3wxiz9kr0ykc8gbz-lix-2.94.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c7w4dnzdyg31wrnx56y17wihi5zaibsl-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590064
