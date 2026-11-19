From: "FelixSchausberger" <FelixSchausberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] man-db: 2.13.1 -> 2.13.3
Date: Thu, 19 Nov 2026 16:42:51 +0000
Message-ID: <590519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590519
X-GitHub-Login: FelixSchausberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Updated man-db from `2.13.1` to `2.13.3`. `2.13.2` fixes test failures and several memory leaks. `2.13.3` fixes a crash regression from `2.13.2`. nixpkgs was still at `2.13.1`. Tested with `nix build .#man-db` on x86_64-linux: `./result/bin/man --version` prints `man 2.13.3`. Tested every binary that supports `--version`; all report `2.13.3`. Retargeted the PR to staging because the bot flagged it as a mass rebuild.

Upstream: https://gitlab.com/man-db/man-db/-/blob/2.13.3/NEWS.md

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Automation disclosure

I used OpenCode with DeepSeek V4.1 Flash 1017 to prepare the version and hash update. I reviewed the diff and verified the result.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590519
base-commit: e77193f2871b42c009cdaeecb3a85d94a91894c6
