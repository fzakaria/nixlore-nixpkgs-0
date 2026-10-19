From: "eviefp" <eviefp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: khal
Date: Mon, 19 Oct 2026 23:31:07 +0000
Message-ID: <576161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576161
X-GitHub-Login: eviefp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Just building khal on at least `nixos-unstable-small`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349678003

### Relevant log output

```console
error: builder for '/nix/store/96875bdi7y020v628g4852my8rf6bhrg-khal-0.14.1.drv' failed to produce output path for output 'man' at '/nix/store/96875bdi7y020v628g4852my8rf6bhrg-khal-0.14.1.drv.chroot/nix/store/bqqh2p7dssk6lcch8va057k6rvhyz5z9-khal-0.14.1-man'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261009.91a5f61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20261008-dev_8dacbdd
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/evie/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/evie/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/evie/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/evie/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4r0g5nzjfbbcrf4xrhlz6g1my75igd3y-lix-2.96.0-dev-pre20261008-dev_8dacbdd/share`
 - nixpkgs: `/nix/store/86p4pyqacjm41fhbjxylv79l63ahd2jl-source`

### Notify maintainers

@antonmosich 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576161
