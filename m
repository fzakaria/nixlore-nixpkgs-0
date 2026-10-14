From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: 155.0.8059.39-1 -> 155.0.8059.79-1
Date: Wed, 14 Oct 2026 20:00:41 +0000
Message-ID: <574124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574124
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same underlying changes as #573787

https://chromereleases.googleblog.com/2026/10/stable-channel-update-for-desktop_01668083673.html

This update includes 37 security fixes.

CVEs:
CVE-2026-110152 CVE-2026-110149 CVE-2026-110136 CVE-2026-110161
CVE-2026-110165 CVE-2026-110148 CVE-2026-110151 CVE-2026-110162
CVE-2026-110170 CVE-2026-110160 CVE-2026-110143 CVE-2026-110146
CVE-2026-110150 CVE-2026-110156 CVE-2026-110137 CVE-2026-110140
CVE-2026-110158 CVE-2026-110145 CVE-2026-110159 CVE-2026-110144
CVE-2026-110153 CVE-2026-110166 CVE-2026-110169 CVE-2026-110168
CVE-2026-110139 CVE-2026-110172 CVE-2026-110164 CVE-2026-110163
CVE-2026-110141 CVE-2026-110138 CVE-2026-110157 CVE-2026-110147
CVE-2026-110154 CVE-2026-110155 CVE-2026-110167 CVE-2026-110171
CVE-2026-110142

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574124
base-commit: 6c87827f311bf9ae4f31628d46ab1b4eccad1c3a
