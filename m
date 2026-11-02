From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.graphql-core: 3.2.7 -> 3.2.13
Date: Mon, 02 Nov 2026 21:37:54 +0000
Message-ID: <582423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582423
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #577785
Resolves #577794

Also adds me as maintainer.

* [3.2.8](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.8)
* [3.2.9](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.9)
* [3.2.10](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.10) - schema coordinates, descriptions on executable definitions, and various validation and execution fixes.
* [3.2.11](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.11) - configurable introspection depth and additional specification-compliance fixes.
* [3.2.12](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.12) - fixes two denial-of-service vulnerabilities in query validation and parsing:
  * CVE-2026-75507 — excessive complexity in `OverlappingFieldsCanBeMerged`.
  * CVE-2026-75508 — parser `max_tokens` limit bypass through comment tokens.
* [3.2.13](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.13) - fixes lexer and synchronous execution edge cases, improves type hints and documentation, and **adds Python 3.15 support**.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582423
base-commit: 4553d9fb6492d55672fbed7aba912f0bd15540f9
