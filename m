From: "kaelte" <kaelte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pg2ods: init at 0.3.0
Date: Tue, 10 Nov 2026 11:51:42 +0000
Message-ID: <586056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586056
X-GitHub-Login: kaelte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [pg2ods](https://codeberg.org/klt/pg2ods) 0.3.0, a command-line
tool that exports PostgreSQL tables, views or query results to a
LibreOffice `.ods` spreadsheet. It is written in Idris 2 and built with
`idris2Packages.buildIdris`. The build runs the upstream self-test,
which needs no database.

Also adds myself (`kaelte`) as maintainer.

Built and tested on `x86_64-linux` against nixos-26.05, because the
current `master` was not yet in the binary cache when I tested it. The
package file is identical for both. `pg2ods` exported tables and
queries from a local PostgreSQL database correctly. Also built and
tested successfully on macOS (`aarch64-darwin`).

AI disclosure: the package expression and this description were drafted
with Claude Code (Claude Opus 5.5). I reviewed them, built and tested
the package myself, and maintain the upstream project.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md]
  and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in
    `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
    functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586056
base-commit: 4a44f4f20c5212edba1cd95da5ae2d8e577c5385
