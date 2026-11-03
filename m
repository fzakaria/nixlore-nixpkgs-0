From: "psionic-k" <psionic-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ratex: init at 0.1.16
Date: Tue, 03 Nov 2026 22:33:10 +0000
Message-ID: <582855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582855
X-GitHub-Login: psionic-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LaTeX renderer written in Rust.  Targets KaTeX compatibility.

[screenshots](https://github.com/erweixin/RaTeX#screenshots)

Used an unstable version until the next tag (0.1.16), when upstream's Cargo.lock will have a tagged version available.

Installed binaries were renamed to match the crate names, which include a `ratex-` prefix, making it clear which package the programs come from.

- `render` -> `ratex-render`
- `render-svg` -> `ratex-svg`
- `render-pdf` -> `ratex-pdf`

I use this program for embedded LaTeX rendering in my editors.  

The package does more than I have made available so far.  I started by packaging the same programs that get included in RaTeX release tarballs.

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582855
base-commit: 0620241eb2034447e9ff81c710ae987c2b5e6487
