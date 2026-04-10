From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: 5.9.0 -> 5.9.1
Date: Fri, 10 Apr 2026 18:33:24 +0000
Message-ID: <508709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508709
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wolfSSL/wolfssl/releases/tag/v5.9.1-stable

Fixes a ton of CVEs:
- [Critical] CVE-2026-5194
- [High] CVE-2026-5264
- [High] CVE-2026-5263
- [High] CVE-2026-5295
- [High] CVE-2026-5466
- [High] CVE-2026-5477
- [High] CVE-2026-5447
- [High] CVE-2026-5500
- [High] CVE-2026-5501
- [High] CVE-2026-5503
- [Med] CVE-2026-5392
- [Med] CVE-2026-5446
- [Med] CVE-2026-5460
- [Med] CVE-2026-5504
- [Med] CVE-2026-5507
- [Low] CVE-2026-5187
- [Low] CVE-2026-5188
- [Low] CVE-2026-5448
- [Low] CVE-2026-5772
- [Low] CVE-2026-5778

Also [Med] CVE-2026-5393 but our builds aren't affected by this.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508709
base-commit: 895e8ce67f996465c2bd33542cb0498e8ba2ba87
