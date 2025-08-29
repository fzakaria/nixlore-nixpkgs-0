From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: envoy
Date: Fri, 29 Aug 2025 23:41:52 +0000
Message-ID: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
$ nix build --json --no-link nixpkgs#envoy
error: hash mismatch in fixed-output derivation '/nix/store/6v9ff67cgjfki7jqgn8zbfgz80hg4lj9-envoy-1.35.1-deps.tar.gz.drv':
         specified: sha256-E6yUSd00ngmjaMds+9UVZLtcYhzeS8F9eSIkC1mZSps=
            got:    sha256-P6RqRUBYK0AuMqDBWnTVue7CL7VtvxBv0ycJVQVT8SM=
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305748831

### Relevant log output

```console
Fetching repository @@remote_jdk8_linux; starting
    Fetching ...ository @@remote_jdk8_macos_aarch64; starting ... (35 fetches)
 no actions running
    Fetching repository @@local_config_cc; starting
    Fetching repository @@remote_jdk8_linux_aarch64; starting
    Fetching repository @@remote_jdk8_linux_s390x; starting
    Fetching repository @@remotejdk11_linux_aarch64; starting
    Fetching repository @@remote_jdk8_windows; starting
    Fetching repository @@remote_jdk8_linux; starting
    Fetching repository @@remote_jdk8_macos_aarch64; starting
    Fetching repository @@remotejdk11_win_arm64; starting ... (38 fetches)
 no actions running
    Fetching repository @@remote_jdk8_linux_aarch64; starting
    Fetching repository @@remote_jdk8_linux_s390x; starting
    Fetching repository @@remotejdk11_linux_aarch64; starting
    Fetching repository @@remote_jdk8_windows; starting
    Fetching repository @@remote_jdk8_linux; starting
    Fetching repository @@remote_jdk8_macos_aarch64; starting
    Fetching repository @@remotejdk11_win_arm64; starting
    Fetching repository @@remote_jdk8_macos; starting ... (60 fetches)
 no actions running
    Fetching repository @@remotejdk11_linux_aarch64; starting
    Fetching repository @@remote_jdk8_linux; starting
    Fetching repository @@remotejdk11_win_arm64; starting
    Fetching repository @@remotejdk11_win; starting
    Fetching repository @@remotejdk17_linux; starting
    Fetching repository @@remotejdk11_linux; starting
    Fetching repository @@remotejdk11_macos; starting
    Fetching ...ository @@remotejdk11_macos_aarch64; starting ... (50 fetches)
 no actions running
    Fetching repository @@remotejdk11_linux_aarch64; starting
    Fetching repository @@remotejdk11_win_arm64; starting
    Fetching repository @@remotejdk11_win; starting
    Fetching repository @@remotejdk17_linux; starting
    Fetching repository @@remotejdk11_linux; starting
    Fetching repository @@remotejdk11_macos; starting
    Fetching repository @@remotejdk11_macos_aarch64; starting
    Fetching ...ository @@remotejdk21_linux_aarch64; starting ... (48 fetches)
 no actions running
    Fetching repository @@remotejdk17_linux; starting
    Fetching repository @@remotejdk11_linux; starting
    Fetching repository @@remotejdk21_linux_aarch64; starting
    Fetching repository @@remotejdk21_win_arm64; starting
    Fetching repository @@remotejdk21_macos_aarch64; starting
    Fetching repository @@remotejdk21_linux; starting
    Fetching repository @@remotejdk21_macos; starting
    Fetching repository @@remotejdk21_win; starting ... (19 fetches)
~/source-patched
installPhase completed in 5 minutes 52 seconds
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.20250823.b1b3291`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(terrorjack): `"nixpkgs"`
 - nixpkgs: `/nix/store/6rxi3wxakm8mcpf7ygsxliqqa4jhw2d7-source`
```

### Notify maintainers

@lukegb hydra fails since #435427: https://hydra.nixos.org/job/nixpkgs/trunk/envoy.x86_64-linux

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438433
