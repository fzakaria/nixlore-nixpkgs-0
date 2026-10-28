From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: 0.1.2 -> 0.1.3
Date: Wed, 28 Oct 2026 22:52:59 +0000
Message-ID: <580274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580274
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates t3code from 0.1.2 to 0.1.3 and refreshes the source and pnpm dependency hashes.

Release notes: https://github.com/pingdotgg/t3code/releases/tag/v0.1.3

Validation on x86_64-linux:
- Full package build passed with system configured sandboxing enabled.
- `nixpkgs-review wip` passed against upstream master: one package built, `t3code`.
- CLI reports `t3 v0.1.3`.
- All 18 resource-monitor Rust unit tests passed during the build.
- Desktop resource monitoring works.
- PDF preview rendering, zoom, search, and reopening work.

## Things done

Updates t3code from 0.1.2 to 0.1.3 and refreshes the source and pnpm dependency hashes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580274
base-commit: 22dd0e6914ee307bdd1f8aa2e7fa09c022f87e85
