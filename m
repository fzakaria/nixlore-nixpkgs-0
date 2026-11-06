From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] mistral-vibe: 3.0.2 -> 3.0.4; python3Packages.mistralai: 2.10.1 -> 3.6.0; python3Packages.opentelemetry-exporter-http-transport: init at 0.64b0
Date: Fri, 06 Nov 2026 00:27:37 +0000
Message-ID: <583829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583829
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #581376

mistral-vibe: 3.0.2 -> 3.0.4
* Diff: https://github.com/mistralai/mistral-vibe/compare/v3.0.2...v3.0.4
* Changelog: https://github.com/mistralai/mistral-vibe/blob/v3.0.4/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 2bf90ea569f6ea36545365dabaa3fd5add6137b9)

---

python3Packages.mistralai: 2.10.1 -> 3.6.0
* Changelog: https://github.com/mistralai/client-python/blob/main/RELEASES.md
* Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 681bbb99b7c616186473670d33e3e388de775644)

Resolves: #583733

---
python3Packages.opentelemetry-exporter-http-transport: init at 0.64b0

(cherry picked from commit 77571904ad99d7f4738cd4deb3c48cb71e0f7a86)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583829
base-commit: efd34f68129f00394df741c0184bf18fa42f9a23
