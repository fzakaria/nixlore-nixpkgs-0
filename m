From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {,ungoogled-}chromium,chromedriver: 153.0.8010.36 -> 153.0.8010.47
Date: Tue, 15 Sep 2026 22:01:38 +0000
Message-ID: <563725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563725
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/09/stable-channel-update-for-desktop_0541751186.html

This update includes 42 security fixes.

CVEs:
CVE-2026-91726 CVE-2026-91721 CVE-2026-91749 CVE-2026-91724 CVE-2026-91728 CVE-2026-91734 CVE-2026-91727 CVE-2026-91743 CVE-2026-91744 CVE-2026-91712 CVE-2026-91748 CVE-2026-91720 CVE-2026-91731 CVE-2026-91747 CVE-2026-91733 CVE-2026-91741 CVE-2026-91709 CVE-2026-91717 CVE-2026-91735 CVE-2026-91708 CVE-2026-91736 CVE-2026-91740 CVE-2026-91710 CVE-2026-91718 CVE-2026-91716 CVE-2026-91746 CVE-2026-91729 CVE-2026-91737 CVE-2026-91711 CVE-2026-91715 CVE-2026-91745 CVE-2026-91723 CVE-2026-91732 CVE-2026-91742 CVE-2026-91714 CVE-2026-91725 CVE-2026-91739 CVE-2026-91713 CVE-2026-91738 CVE-2026-91730 CVE-2026-91722 CVE-2026-91719

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nixos/tests/chromium.nix`) 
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563725
base-commit: f7eeb625570aec56c7fc0655af3eac92cee273c0
