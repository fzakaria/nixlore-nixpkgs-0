From: "cooparo" <cooparo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bisq2: 2.1.11 -> 2.1.12
Date: Sat, 22 Aug 2026 14:08:04 +0000
Message-ID: <555406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555406
X-GitHub-Login: cooparo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `bisq2` to v2.1.12, an important security release from upstream fixing vulnerabilities identified during Bisq's recent security audit: reputation privacy/integrity, bonded-role validation, and Bisq 1 bridge reliability.

Changelog: https://github.com/bisq-network/bisq2/releases/tag/v2.1.12

No packaging-level breaking changes; only the `version` and the `.deb`/`.deb.asc` hashes changed. The GPG signature on the new `.deb` was manually verified against Bisq's known signing keys (good signature from Alejandro García) before updating the hashes.

> **Disclosure:** This PR's code changes and description were produced with assistance from Claude Code (Anthropic, model `claude-sonnet-5`), reviewed, built, and tested by the submitter before opening this PR, per the [automation/AI policy].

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/555406
base-commit: c5005a3de2acf2586d2494e9e1817119aba12637
