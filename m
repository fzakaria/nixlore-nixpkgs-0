From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: joplin-desktop
Date: Tue, 29 Sep 2026 22:01:05 +0000
Message-ID: <568397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A joplin-desktop

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/joplin-desktop.x86_64-linux

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/yw0kf0kr06h7cpx8fwzg8d20pp7xwalf-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Error: fetching all sources

Caused by:
    0: unable to find missing hash for @esbuild/aix-ppc64@npm:0.27.2
    1: 
       Error fetching berry dependencies:
       
       The missingHashes passed to fetchYarnBerryDeps was either missing or outdated
       and did not match the provided yarn.lock file.  Refer to the manual for more
       information:
       
       https://nixos.org/manual/nixpkgs/unstable/#javascript-yarnBerry-missing-hashes
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260915.d0a9573`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260913-dev_f04a78f
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/hexa/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/hexa/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/hexa/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/hexa/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/43zg6v1b1pjjb0d3bv78hfkypbr9wls8-lix-2.96.0-dev-pre20260913-dev_f04a78f/share`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/store/02bkx5bdp0yi2yfmspay3121jk2a67k9-source`

### Notify maintainers

@fugidev 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568397
