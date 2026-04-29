From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] samtools: 1.22.1 -> 1.23.1; htslib: 1.22 -> 1.23.1; bcftools: 1.22 -> 1.23.1
Date: Wed, 29 Apr 2026 20:35:04 +0000
Message-ID: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

samtools: 1.22.1 -> 1.23.1

Diff: https://github.com/samtools/samtools/compare/1.22.1...1.23.1
Changelogs:
> https://github.com/samtools/samtools/releases/tag/1.23.1
> https://github.com/samtools/samtools/releases/tag/1.23
> https://github.com/samtools/samtools/releases/tag/1.22.2

bcftools: 1.22 -> 1.23.1

Diff: https://github.com/samtools/bcftools/compare/1.22...1.23.1
Changelogs:
> https://github.com/samtools/bcftools/releases/tag/1.23.1
> https://github.com/samtools/bcftools/releases/tag/1.23
> https://github.com/samtools/bcftools/releases/tag/1.22.1

htslib: 1.22 -> 1.23.1

Diff: https://github.com/samtools/htslib/compare/1.22...1.23.1
Changelogs:
> https://github.com/samtools/htslib/releases/tag/1.23.1
> https://github.com/samtools/htslib/releases/tag/1.23
> https://github.com/samtools/htslib/releases/tag/1.22.2
> https://github.com/samtools/htslib/releases/tag/1.22.1

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/514848
base-commit: b5fd8887e528c19f484cd92991d0b0b418537e91
