From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcupsfilters: apply patches for CVE-2025-64503 and CVE-2025-57812
Date: Fri, 14 Nov 2025 14:15:34 +0000
Message-ID: <461597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461597
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenPrinting/libcupsfilters/security/advisories/GHSA-jpxg-qc2c-hgv4
https://github.com/OpenPrinting/libcupsfilters/security/advisories/GHSA-rc6w-jmvv-v7gx
https://github.com/OpenPrinting/libcupsfilters/security/advisories/GHSA-fmvr-45mx-43c6
https://github.com/OpenPrinting/cups-filters/security/advisories/GHSA-893j-2wr2-wrh9

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461597`
Commit: `98fbc45e13fd8351c49fd5247de771fec33e5e78`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- cups-browsed
- cups-filters
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- libcupsfilters
- libppd
- ocsinventory-agent
- ocsinventory-agent.devdoc
- perl538Packages.NetCUPS
- perl538Packages.NetCUPS.devdoc
- perlPackages.NetCUPS (perl540Packages.NetCUPS)
- perlPackages.NetCUPS.devdoc (perl540Packages.NetCUPS.devdoc)
- ptouch-driver
- splix
- system-config-printer

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461597`
Commit: `98fbc45e13fd8351c49fd5247de771fec33e5e78`

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- cups-browsed
- cups-filters
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- libcupsfilters
- libppd
- ocsinventory-agent
- ocsinventory-agent.devdoc
- perl538Packages.NetCUPS
- perl538Packages.NetCUPS.devdoc
- perlPackages.NetCUPS (perl540Packages.NetCUPS)
- perlPackages.NetCUPS.devdoc (perl540Packages.NetCUPS.devdoc)
- ptouch-driver
- splix
- system-config-printer

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461597
base-commit: 782c69f3ba69db718dc56e1870b80f073b373d26
