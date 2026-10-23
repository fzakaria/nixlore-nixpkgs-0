From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloudflare-warp: 2026.8.2110.0 -> 2026.8.2115.0
Date: Fri, 23 Oct 2026 12:49:16 +0000
Message-ID: <577840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577840
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update cloudflare-warp from 2026.8.2110.0 to 2026.8.2115.0.

This is a targeted update in response to the [eMudhra CA incident](https://blog.cloudflare.com/emudhra-certificate-compromise/#what-customers-should-do). Only the WARP client is bumped; no packaging changes. Hashes refreshed for all three platforms (x86_64-linux, aarch64-linux, aarch64-darwin).

Changelog: https://github.com/cloudflare/cloudflare-docs/blob/production/src/content/warp-releases/linux/ga/2026.8.2115.0.yaml

cc @marcusramberg @anish

AI disclosure: this PR description was drafted with Claude Code (Claude Opus 5.5) and reviewed by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577840
base-commit: ba87f127ecda71547ec8066ff3d2e2c21856597f
