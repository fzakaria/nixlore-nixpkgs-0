From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium,chromedriver: 154.0.8037.57 -> 154.0.8037.92
Date: Tue, 29 Sep 2026 20:28:10 +0000
Message-ID: <568373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568373
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note:** https://chromium.googlesource.com/ is currently throwing http/503 for unauthenticated requests, including the tarballs endpoint :melting_face:  

---

https://chromereleases.googleblog.com/2026/09/stable-channel-update-for-desktop_01807488085.html

This update includes 33 security fixes.

CVEs:
CVE-2026-102331 CVE-2026-102317 CVE-2026-102312 CVE-2026-102313 CVE-2026-102299 CVE-2026-102306 CVE-2026-102307 CVE-2026-102323 CVE-2026-102303 CVE-2026-102311 CVE-2026-102300 CVE-2026-102326 CVE-2026-102316 CVE-2026-102304 CVE-2026-102328 CVE-2026-102309 CVE-2026-102325 CVE-2026-102308 CVE-2026-102301 CVE-2026-102319 CVE-2026-102324 CVE-2026-102318 CVE-2026-102329 CVE-2026-102315 CVE-2026-102302 CVE-2026-102321 CVE-2026-102320 CVE-2026-102310 CVE-2026-102327 CVE-2026-102330 CVE-2026-102314 CVE-2026-102305

## Things done

- Built on platform:
  - [x] x86_64-linux
    - [x] chromedriver
    - [x] chromium
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] (`nixosTests.chromium`).
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568373
base-commit: 00b8f46f298446016fc4a8c11c651f0858ecbc01
