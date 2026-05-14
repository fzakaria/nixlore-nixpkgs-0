From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] luaPackages.dkjson: 2.8-2 -> 2.10-1
Date: Thu, 14 May 2026 00:36:45 +0000
Message-ID: <519964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519964
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

> Version 2.10 (2026-05-13)
>
>     Download [dkjson.lua version 2.10](https://dkolf.de/dkjson-lua/dkjson-2.10.lua)
>     Read the [documentation](https://dkolf.de/dkjson-lua/readme-2.10.md)
>
> Changes since version 2.9:
>
>     Fix regression in the pure-Lua decoder introduced in 2.9: This is a security vulnerability enabling denial-of-service attacks (unterminated loop) with a well-crafted (invalid JSON) input string.
>
> Version 2.9 (2026-04-29)
>
>     Download [dkjson.lua version 2.9](https://dkolf.de/dkjson-lua/dkjson-2.9.lua)
>     Read the [documentation](https://dkolf.de/dkjson-lua/readme-2.9.md)
>
> Changes since version 2.8:
>
>     Performance improvements for the pure-Lua decoder.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519964
base-commit: d8be957ee60d2f26dd1880a86cbb46c2c8ac9a5a
