From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] paperless-ngx-beta: init at 3.0.0-beta.rc1
Date: Thu, 07 May 2026 00:03:42 +0000
Message-ID: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Paperless NGX 3.0.0 beta release as a new top-level derivation, alongside the existing 2.20 one

https://github.com/paperless-ngx/paperless-ngx/tree/v3.0.0-beta.rc1

Blocked on:
~~https://github.com/NixOS/nixpkgs/pull/517459~~ ~~https://github.com/NixOS/nixpkgs/pull/517460~~ ~~https://github.com/NixOS/nixpkgs/pull/517463~~ ~~https://github.com/NixOS/nixpkgs/pull/517461~~
https://github.com/NixOS/nixpkgs/pull/517473

Due to the lack of stacked diffs on github, I rebased this PR on top of all the dependencies.
The only files from the diff that this PR touches are `paperless-ngx/beta.nix` and `all-packages.nix`. See the very last two commits (all others are the PRs above)
(and paperless/package.nix to add `__structuredAttrs`)

Using it with the nixos module works as expected on my machine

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517478
base-commit: 0a94140b818fb7ad285830d9eab177514c1d24dc
