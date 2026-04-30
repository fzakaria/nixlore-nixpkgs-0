From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/53] various: update github owner names
Date: Thu, 30 Apr 2026 00:12:09 +0000
Message-ID: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/issues/514132
- extracted from #514568 (originally `treewide: update changelog`)

Collected with the same script as the tracking issue, by setting the filter to `status == 301`. [Full list here](https://gist.github.com/Sigmanificient/69dfb937802af246636a896368a8ef1f).
Added a condition to find owner name only mismatches.

These change were done manually and all changelog were tested in firefox.

Ommitted the following (to keep the pr simpler):
- `cjose`, `granted`, `jfmt`, `poetry-plugin-up` changelog url 404
- https://github.com/NixOS/nixpkgs/pull/510027
- https://github.com/NixOS/nixpkgs/pull/514162
- `expected-lite`, `optional-lite` changelog point to a 10 years old file, will deal in it own pr
- [`gmap`](https://github.com/marawny/gmap/releases/tag/0.3.3), [`colors` (dune)](https://github.com/ocaml-tui/colors/blob/0.0.1/CHANGES.md), [`tty` (dune)](https://github.com/ocaml-tui/tty/blob/0.0.2/CHANGES.md) repo was archived

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514908
base-commit: c5262a4c64ad94d49b2ae8a6d889ef0196a9963f
