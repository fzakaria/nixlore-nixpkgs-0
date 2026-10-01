From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: 0.0.42 -> 0.0.44
Date: Thu, 01 Oct 2026 10:34:31 +0000
Message-ID: <568977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568977
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pingdotgg/t3code/releases/tag/v0.0.44
https://github.com/pingdotgg/t3code/releases/tag/v0.0.43

Diff: https://github.com/pingdotgg/t3code/compare/v0.0.42...v0.0.44

Hash-only bump; no packaging changes required:

- Electron stays at 44.4.2, pnpm at 11.10.0.
- `t3code.resourceMonitor` `cargoHash` is unchanged.
- Packaging-relevant upstream changes (none needed adjustments):
  - node-pty bumped to 1.2.0-beta.15 (pingdotgg/t3code#13748)
  - Linux URL handler now also copies its icon and refreshes the desktop MIME cache, both best-effort (pingdotgg/t3code#8673)
  - Self-updating Linux `.deb` added to the release pipeline only; `build:desktop` is unaffected (pingdotgg/t3code#13575)

Updated with `nix-update t3code.unwrapped --use-github-releases` and `nix-update t3code.resourceMonitor --version=skip`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568977
base-commit: bd343dcba1f3230d46f68b0c3e8fff771f5fa73c
