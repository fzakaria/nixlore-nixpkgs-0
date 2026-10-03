From: "es-sai-fi" <es-sai-fi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vis: 0.9 -> 0.9-unstable-2026-10-03, modernize, use Lua 5.5
Date: Sat, 03 Oct 2026 20:55:01 +0000
Message-ID: <569960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569960
X-GitHub-Login: es-sai-fi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last release was 2 years ago and since then there's been various changes: bug fixes, addition of a nix lexer for syntax highlighting (https://github.com/martanne/vis/issues/880), project now vendoring its own `libtermkey`.

- Switched from `makeWrapper` to `makeBinaryWrapper`
- Enabled `structuredAttrs` and `strictDeps`
- Removed `Application` from desktop item categories (deprecation warning)
- Use of `genLuaCPathAbsStr` and `genLuaPathAbsStr` to generate `LUA_CPATH` and `LUA_PATH` respectively
- Modified to use Lua 5.5 (#570322)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569960
base-commit: 0baf5231e9cc081f1d93597795f96260b523d52e
