From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shopware-cli: 0.17.0 -> 0.19.5
Date: Fri, 23 Oct 2026 09:49:24 +0000
Message-ID: <577736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577736
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update shopware-cli from 0.17.0 to 0.19.5 and use `buildGo127Module` to meet upstream's Go 1.27 requirement. Add `maltejanz` (GitHub: MalteJanz) as a maintainer alongside `shyim` in a separate commit.

[Upstream releases and changelogs](https://github.com/shopware/shopware-cli/releases) · [0.19.5 release](https://github.com/shopware/shopware-cli/releases/tag/0.19.5)

Validated on an OrbStack NixOS aarch64-linux machine:
- `nix-build -A shopware-cli --no-out-link` succeeded, including the upstream Go test suite.
- The built `shopware-cli --version` reports `0.19.5`.
- `nix-instantiate --eval --strict --json -A shopware-cli.meta.maintainers` resolves both maintainers.
- `git diff --check` passed.

Automation disclosure: OpenAI Codex (GPT-6) assisted with the package changes, commit messages, validation commands, and this PR description. Both commits include `Assisted-by:` trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577736
base-commit: d42b22716e908d92b6dbcbe9226a07b1e9379480
