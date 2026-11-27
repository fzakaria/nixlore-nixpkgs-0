From: "MaxCan-Code" <MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] growler-k: init at 0-unstable-2026-11-27
Date: Fri, 27 Nov 2026 17:33:16 +0000
Message-ID: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `ngn-k` (dropped in e82ce26603da) with its maintained fork: https://codeberg.org/growler/k.

Resolve #528907 #567092 by applying their changes (drop patches, add tests, and mark available on unix).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [nixpkgs-vet].
  - [x] [nixpkgs-hammering] reports only [explicit-phases] for `installPhase`, which is unavoidable (upstream's Makefile has no install target).
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[nixpkgs-vet]: https://github.com/NixOS/nixpkgs-vet
[nixpkgs-hammering]: https://github.com/jtojnar/nixpkgs-hammering
[explicit-phases]: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/explicit-phases.md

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

Disclosure per the automation/AI policy: the investigation and package changes were assissted by Claude Code (Claude Fable 5.1); every change was reviewed, built, tested, and approved by me, and the commits carry `Assisted-by:` trailers. I wrote this descripton by hand.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594272
base-commit: 1fef7aadb6c6a39d8089a22ad752a5728e429ac6
