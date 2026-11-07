From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] homebox: 0.26.2 -> 0.27.1
Date: Sat, 07 Nov 2026 14:52:19 +0000
Message-ID: <584524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584524
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sysadminsmedia/homebox/compare/v0.26.2...v0.27.1

Resolves: #584401
Resolves: #584423
Resolves #584422

Security vulns addressed:

- GHSA-mw9p-fhpj-jf82
- GHSA-h7wm-wjr6-cfxh
- GHSA-mgw9-qw3h-224m
- GHSA-58m4-m8xj-v3j2
- GHSA-754m-5j7m-8wfv
- GHSA-59cq-p2m6-hh23
- GHSA-j935-m3f2-frrj
- GHSA-4gp5-59x3-vhhg
- GHSA-4p8r-vm9v-c9pm
- GHSA-wxcf-4p4j-vhvg
- GHSA-g3p9-jfjj-pqgw
- GHSA-xqg9-6xxv-3452
- GHSA-h4x5-6587-jpwp
- GHSA-jm28-2xm3-m6m5
- GHSA-rhfm-x4x2-p3qr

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
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584524
base-commit: ee749e3fbdcb371057f5d2379c593eb36359ecb8
