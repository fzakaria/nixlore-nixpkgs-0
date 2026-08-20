From: "Noderyos" <Noderyos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] satdump: 1.2.2 -> 2.0.0-unstable-2026-08-17
Date: Thu, 20 Aug 2026 17:25:49 +0000
Message-ID: <554751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554751
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For over two years, v1.x has not received any updates.
Developers have been working on v2.0.0 since then and recommended in June 2026 that users switch to it, even though there is not yet an official release.

Version 2.0.0 adds support for many new satellites, a new signal analysis system, as well as significant improvements in performance and support for existing ones

- The detailed blog post from August 2025: [Towards 2.0.0 (Finally!?)](https://www.satdump.org/articles/2025-08-12-towards-2.0.0.htm)
- The more concise blog post from June 2026: [First 2.0.0 Alpha Releases](https://www.satdump.org/articles/2026-02-21-releasing-alpha.2.0.0.htm)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/554751
base-commit: a718ac06264a6eb180294b577aa9067c3f69e7e8
