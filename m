From: "duhubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zzt-rust: init at 1.0.1
Date: Wed, 09 Dec 2026 23:37:55 +0000
Message-ID: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209233755.p86gO9g0cwP96sLwJ7Q7pI7gjy6coEQcbW7SiWspLEc@z>

Adds `zzt-rust` 1.0.1, a modern cross-platform Rust port of Tim Sweeney's 1991 DOS game ZZT 3.2 featuring a native EGA graphical window, classic 80x25 terminal UI (`--tui`), ZZT-OOP interpreter, and built-in world editor.

- Homepage: https://github.com/duhubz/zzt-rust
- License: MIT (bundles only the MIT-licensed *Reconstruction of ZZT* `DEMO.ZZT`, `ZZT.DAT`, and `*.HLP` resources; Epic MegaGames shareware `TOWN.ZZT` is excluded)
- **AI/automation disclosure:** This packaging expression and PR were prepared with AI coding-agent assistance under the direction of the upstream maintainer (`@duhubz`), built and verified cleanly with `nix-build` on `x86_64-linux` (all Cargo tests pass and `./result/bin/zzt-rust --dump-json ./result/share/zzt-rust/DEMO.ZZT` succeeds).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600096
base-commit: e5b758a22dc73c69a743e432b94dc21c7440e171
