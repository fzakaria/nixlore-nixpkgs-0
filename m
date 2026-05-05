From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages.age: 1.6.0 -> 1.7.0
Date: Tue, 05 May 2026 14:58:47 +0000
Message-ID: <516900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516900
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Release v1.7.0 for PG17](https://github.com/apache/age/releases/tag/PG17%2Fv1.7.0-rc0)
[Release v1.7.0 for PG18](https://github.com/apache/age/releases/tag/PG18%2Fv1.7.0-rc0)

I have not updated PG14/PG15, as there seem to be a breaking change between 1.5.0 -> 1.6.0 (see [Release v1.6.0 for PG14](https://github.com/apache/age/releases/tag/PG14%2Fv1.6.0-rc0)). Version 1.6.0 is still latest for PG16.

Please double-check this MR before merging. Thank you.

## Things done

I built the package against PostgreSQL 18 and ran `CREATE EXTENSION age`. I have not built the package against PostgreSQL 17, only prefetched the hash. There should be no changes for PG16 and below.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/516900
base-commit: b80a785a1e84b60af767cc6cabc48857da0c0c5d
