From: "csanthiago" <csanthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumi-bin: 3.250.0 -> 3.253.0
Date: Wed, 15 Jul 2026 08:52:17 +0000
Message-ID: <542162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542162
X-GitHub-Login: csanthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updated `pulumi-bin` from 3.250.0 to [3.253.0](https://github.com/pulumi/pulumi/releases/tag/v3.253.0).

Also removed the `x86_64-darwin` platform from `update.sh`, because Nixpkgs 26.11 dropped support for it (see `pkgs/top-level/default.nix` and `doc/release-notes/rl-2611.section.md`).

> This change was prepared with assistance from Crush (kimi-for-coding-highspeed); the commit includes the required `Assisted-by:` trailer per `CONTRIBUTING.md`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - NixOS tests (none exist for `pulumi-bin`)
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
- [x] Tested execution of binary files: `./result/bin/pulumi version` reports `v3.253.0`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @jlesquembre @cpcloud @wrbbz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542162
base-commit: fae0dd09d147ecd1931e64e7a549eb3f9a107623
