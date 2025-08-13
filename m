From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perlPackages.CatalystAuthenticationCredentialHTTP: apply patch for CVE-2025-40920
Date: Wed, 13 Aug 2025 13:05:27 +0000
Message-ID: <433389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433389
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/perl-catalyst/Catalyst-Authentication-Credential-HTTP/pull/1

Also init perlPackages.CryptSysRandom at 0.007 since it is now a required dependency.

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

Command: `nixpkgs-review pr 433389`
Commit: `ad8f238ec41203d8e3d3737c2f9e4885a9a7296e`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- perl538Packages.CatalystAuthenticationCredentialHTTP
- perl538Packages.CatalystAuthenticationCredentialHTTP.devdoc
- perl538Packages.CryptSysRandom
- perl538Packages.CryptSysRandom.devdoc
- perlPackages.CatalystAuthenticationCredentialHTTP (perl540Packages.CatalystAuthenticationCredentialHTTP)
- perlPackages.CatalystAuthenticationCredentialHTTP.devdoc (perl540Packages.CatalystAuthenticationCredentialHTTP.devdoc)
- perlPackages.CryptSysRandom (perl540Packages.CryptSysRandom)
- perlPackages.CryptSysRandom.devdoc (perl540Packages.CryptSysRandom.devdoc)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433389
base-commit: 91a605bde74317fb21019e4543cb57b45d46f7f6
