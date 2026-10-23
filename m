From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] t3code: 0.1.0 -> 0.1.2
Date: Fri, 23 Oct 2026 13:20:27 +0000
Message-ID: <577858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577858
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates T3 Code from 0.1.0 to 0.1.2 and adds @0x4bs3nt as a co-maintainer.

- Refreshes the source and pnpm dependency hashes.
- Uses Node.js 26 and pnpm 12 to match upstream requirements.
- Keeps Electron at 44.9.3; the resource monitor's `cargoHash` is unchanged.

[Release notes](https://github.com/pingdotgg/t3code/releases/tag/v0.1.2) · [Upstream diff](https://github.com/pingdotgg/t3code/compare/v0.1.0...v0.1.2)

Validated on x86_64-linux;
- Full package build, including all 18 resource-monitor tests.
- `nixpkgs-review wip --no-shell --print-result`: 1 package built (`t3code`), no failures.
- `nixfmt --check` and `git diff --check`.

cc @iamanaws @qweered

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577858
base-commit: 3ec636362e1816bc2f0888fa0fa2c69f1bc9e504
