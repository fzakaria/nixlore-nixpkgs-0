From: "equwal" <equwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sad-2f30: init at 0-unstable-2021-01-21
Date: Tue, 13 Oct 2026 13:36:18 +0000
Message-ID: <573601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573601
X-GitHub-Login: equwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://git.2f30.org/sad/ (no release tags or tarballs; packaged master at 103dca11868636dba3b8ae04ab4dbbc7bd5b8b9f, 2021-01-21). License: ISC.

Attribute: `sad-2f30`, because `sad` is already taken by ms-jpq's search-and-replace tool. `meta.mainProgram = "sad"`.

Source URL: `https://git.2f30.org/sad` (dumb HTTP; `git://git.2f30.org/sad.git` timed out).

Tested on x86_64-linux (KISS Linux host, `--option sandbox true`): `./result/bin/sad -h` loads all six libraries and prints `usage: sad [-f sock]`.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This PR was prepared with Claude Code (Claude Opus 5.5); both commits carry the `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573601
base-commit: 5cb97b08160c63784d7fc98515ff703fcf9fe93b
