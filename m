From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 05:39:49 +0000
Message-ID: <531887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v0.15.5...v0.16.10
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v0.16.10
* update module to run more upstream unit/integration tests
* clean up module to increase readability and group phase attributes
  logically
* update doCheck to run on all linux and darwin platforms

---

stalwart_0_16.spam-filter: init at 3.0.0

* 3.x.x introduces non-backwards compatible changes thus only compatible
  with stalwart versions 0.16.x or greater
* diff: https://github.com/stalwartlabs/spam-filter/compare/v2.0.5...v3.0.0
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.0

---

stalwart_0_16.webui: init at 1.0.4

* upstream switched to Vite as frontend framework
* repo: https://github.com/stalwartlabs/webui
* diff: https://github.com/stalwartlabs/webui/compare/v1.0.0...v1.0.4
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v1.0.4

Resolves: https://github.com/NixOS/nixpkgs/issues/511880

---

stalwart: rename to stalwart_0_15

* pin existing package defined at `stalwart` to `0.15.5`
* add `stalwart` alias with warning to `stalwart_0_15`
* update `stalwart-webadmin`, `stalwart-spam-filter`,
  `stalwart-enterprise` references
* add __structuredAttrs attr

---

stalwart.spam-filter: rename to stalwart_0_15.spam-filter

* move sub-package to `stalwart_0_15`
* add __structuredAttrs attr

---

stalwart.webadmin: rename to stalwart_0_15.webadmin

* move sub-package to `stalwart_0_15`
* add __structuredAttrs attr

Related: https://github.com/NixOS/nixpkgs/issues/511880
Related to: #511880 #512341

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531887
base-commit: 0a6cb89ffee045e2095dfd97d1a3eefddf88e013
