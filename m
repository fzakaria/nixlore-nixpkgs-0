From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quartus-prime-lite
Date: Fri, 02 Oct 2026 21:20:06 +0000
Message-ID: <569588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569588
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

The hashes have changed for some reason.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

<SORRY, HYDRA GIVES ME A TIMEOUT, I CAN'T CHECK THE STATUS :sad-face:>

### Relevant log output
```console
error: hash mismatch in fixed-output derivation '/nix/store/2zpn948kaxgg09g2x490c1fw3sya3nhf-max10-25.1std.0.1129.qdz.drv':
           likely URL: (unknown)
            specified: sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=
                  got: sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=
        expected path: /nix/store/mgnk7hb41ckxkp41qr8yjdaqlwn2003p-max10-25.1std.0.1129.qdz
             got path: /nix/store/7qjj6wlw709sh7ywk4jx56z266jb72y6-max10-25.1std.0.1129.qdz
error: hash mismatch in fixed-output derivation '/nix/store/jzhjrq4l0sylkndddxdxrnfzwi2i5ckn-max10-25.1std.0.1129.qdz.drv':
           likely URL: (unknown)
            specified: sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=
                  got: sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=
        expected path: /nix/store/mgnk7hb41ckxkp41qr8yjdaqlwn2003p-max10-25.1std.0.1129.qdz
             got path: /nix/store/7qjj6wlw709sh7ywk4jx56z266jb72y6-max10-25.1std.0.1129.qdz
error: hash mismatch in fixed-output derivation '/nix/store/hpj38dpgcmh8gycgyzd2mk04c9l2glp4-cyclone-25.1std.0.1129.qdz.drv':
           likely URL: (unknown)
            specified: sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=
                  got: sha256-xu9EDctO4yQd/crA6pTCfpvlGKllSEK58c7ZPvDmBN0=
        expected path: /nix/store/rgx2z0risaz6jgp6qqpzi3651mpjnwbx-cyclone-25.1std.0.1129.qdz
             got path: /nix/store/c9iwqs2bmgc0hf65r4x6sldj3mbjkciz-cyclone-25.1std.0.1129.qdz
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.11 (Zokor), 26.11.20260908.d6524aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i3x3d9ym1ja94vpjn14in2snyg2rpnnn-lix-2.95.2/share`
 - channels(user): `""`
 - nixpkgs: `/nix/store/j0xsrr9a6dx6b4rf3lnzmak43ff82cs6-source`

### Notify maintainers

@bjornfor @kwohlfahrt @zainkergaye @doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569588
