From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] invoiceplane: 1.7.0 -> 1.7.1
Date: Thu, 19 Feb 2026 17:05:39 +0000
Message-ID: <492175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492175
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #492036, #492037, #492038, #492039, #492040, #492041, #492042, #492043, #492044, #492045, #492046

Upstream security advisories:
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-88gq-mv54-v3fc (**Critical**)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-g6rw-m9mf-33ch (**Critical**)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-5mxx-553h-m62w (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-r9rq-f946-6x54 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-485m-4725-2428 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-w2wc-6mf4-99x8 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-wrr7-2f27-8h94 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-xxvr-2564-6jg6 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-3wjq-822q-98f4 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-432m-jv69-qp5j (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-ccpx-2v5c-cc24 (medium)
* https://github.com/InvoicePlane/InvoicePlane/security/advisories/GHSA-73x8-gr6v-vjvj (medium)

Upstream release notes:
https://github.com/InvoicePlane/InvoicePlane/releases/tag/v1.7.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492175
base-commit: ff246e499c33164ff8c27d820035d56b95eff4ca
