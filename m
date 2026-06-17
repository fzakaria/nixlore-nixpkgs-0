From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: 149.0.7827.114-1 -> 149.0.7827.155-1
Date: Wed, 17 Jun 2026 19:05:20 +0000
Message-ID: <532751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532751
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same underlying changes as #532650

https://chromereleases.googleblog.com/2026/06/stable-channel-update-for-desktop_01750511403.html

This update includes 33 security fixes.

CVEs:
CVE-2026-12437 CVE-2026-12438 CVE-2026-12439 CVE-2026-12440
CVE-2026-12441 CVE-2026-12442 CVE-2026-12443 CVE-2026-12444
CVE-2026-12445 CVE-2026-12446 CVE-2026-12447 CVE-2026-12448
CVE-2026-12449 CVE-2026-12450 CVE-2026-12451 CVE-2026-12452
CVE-2026-12453 CVE-2026-12454 CVE-2026-12455 CVE-2026-12456
CVE-2026-12457 CVE-2026-12458 CVE-2026-12459 CVE-2026-12460
CVE-2026-12461 CVE-2026-12462 CVE-2026-12463 CVE-2026-12464
CVE-2026-12465 CVE-2026-12466 CVE-2026-12467 CVE-2026-12468
CVE-2026-12469

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532751
base-commit: e096545465b135b1cb340692d0f68c41ce853c64
