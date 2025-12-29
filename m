From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.YAMLSyck: 1.34 -> 1.36
Date: Mon, 29 Dec 2025 18:39:51 +0000
Message-ID: <475119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475119
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-11683.
```
1.36 Oct 10 2025
- Address memory corruption leading to 'str' value being set on empty keys
  Thanks @timlegge
1.35 Oct 9 2025
- Address parsing error related to string detection on read for empty strings.
```
Fixes #475110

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

Command: `nixpkgs-review pr 475119`
Commit: `68535984e661cd041de91066b3118768fbb4d69f`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- perl538Packages.BeanstalkClient
- perl538Packages.BeanstalkClient.devdoc
- perl538Packages.CPAN
- perl538Packages.CPAN.devdoc
- perl538Packages.GraphicsColor
- perl538Packages.GraphicsColor.devdoc
- perl538Packages.MooseXStorage
- perl538Packages.MooseXStorage.devdoc
- perl538Packages.MooseXStorageFormatJSONpm
- perl538Packages.MooseXStorageFormatJSONpm.devdoc
- perl538Packages.YAMLSyck
- perl538Packages.YAMLSyck.devdoc
- perlPackages.BeanstalkClient (perl540Packages.BeanstalkClient)
- perlPackages.BeanstalkClient.devdoc (perl540Packages.BeanstalkClient.devdoc)
- perlPackages.CPAN (perl540Packages.CPAN)
- perlPackages.CPAN.devdoc (perl540Packages.CPAN.devdoc)
- perlPackages.GraphicsColor (perl540Packages.GraphicsColor)
- perlPackages.GraphicsColor.devdoc (perl540Packages.GraphicsColor.devdoc)
- perlPackages.MooseXStorage (perl540Packages.MooseXStorage)
- perlPackages.MooseXStorage.devdoc (perl540Packages.MooseXStorage.devdoc)
- perlPackages.MooseXStorageFormatJSONpm (perl540Packages.MooseXStorageFormatJSONpm)
- perlPackages.MooseXStorageFormatJSONpm.devdoc (perl540Packages.MooseXStorageFormatJSONpm.devdoc)
- perlPackages.YAMLSyck (perl540Packages.YAMLSyck)
- perlPackages.YAMLSyck.devdoc (perl540Packages.YAMLSyck.devdoc)
- shelldap

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475119
base-commit: 2acf83b5c0ac505eef937d7e4b23f4846f03c4fb
