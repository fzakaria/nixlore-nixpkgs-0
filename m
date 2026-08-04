From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trzsz-ssh: 0.1.24 -> 0.1.26
Date: Tue, 04 Aug 2026 06:49:05 +0000
Message-ID: <549041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549041
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump `trzsz-ssh` from 0.1.24 to 0.1.26

Added `checkFlags` to skip a failing test.

The comment I added is hard to explain without actually looking at the test itself.

`
Running phase: checkPhase
--- FAIL: TestTableExample (0.00s)
    table_test.go:117: expected:

        ┌──────────┬───────────────────────────────┬─────────────────┐
        │ LANGUAGE │            FORMAL             │    INFORMAL     │
        ├──────────┼───────────────────────────────┼─────────────────┤
        │ Chinese  │ 您好                          │ 你好            │
        │ Japanese │ こんにちは                    │ やあ            │
        │ Russian  │ Здравствуйте                  │ Привет          │
        │ Spanish  │ Hola                          │ ¿Qué tal?       │
        │ English  │ You look absolutely fabulous. │ How's it going? │
        └──────────┴───────────────────────────────┴─────────────────┘

        got:  (color is unable to be rendered but it will show the borders as purple)

        ┌──────────┬───────────────────────────────┬─────────────────┐
        │ LANGUAGE │            FORMAL             │    INFORMAL     │
        ├──────────┼───────────────────────────────┼─────────────────┤
        │ Chinese  │ 您好                          │ 你好            │
        │ Japanese │ こんにちは                    │ やあ            │
        │ Russian  │ Здравствуйте                  │ Привет          │
        │ Spanish  │ Hola                          │ ¿Qué tal?       │
        │ English  │ You look absolutely fabulous. │ How's it going? │
        └──────────┴───────────────────────────────┴─────────────────┘
FAIL
FAIL    github.com/trzsz/trzsz-ssh/internal/table       0.029s
`

Recommended in a terminal that supports color to run `nix-build -A trzsz-ssh` without the `checkFlags` to actually see the colored border.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549041
base-commit: e8b5226f60faff47f095137159f50119f4a9789b
