From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freescout: 1.8.241 -> 1.8.251
Date: Sun, 15 Nov 2026 23:18:10 +0000
Message-ID: <588793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588793
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freescout-help-desk/freescout/releases/tag/1.8.242
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.243
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.244
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.245
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.246
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.247
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.248
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.249
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.250
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.251

Fixes:
GHSA-3848-qr89-46r9, GHSA-3xfh-rcc6-75fr, GHSA-625r-7399-m8rj, GHSA-6q4w-p2f4-q8q8, GHSA-7vcv-4xfj-p598, GHSA-c359-7mcr-j3xx, GHSA-c8rg-2r2h-5vgc, GHSA-cxf4-7mrp-vvpr, GHSA-f9x3-7vq9-cph6, GHSA-hmhp-3vmh-wr85, GHSA-mm6p-53cp-mcx7, GHSA-qgjh-pmpj-85m6, GHSA-qp58-4g6r-qq78, GHSA-r79h-87qg-7gr3, GHSA-vcgj-6qfr-7qr6, GHSA-w3jr-fphw-whgv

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
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588793
base-commit: d732eda8e9c39647b5bdd9f64140ee777c63f38d
