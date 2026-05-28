From: "gusahlg" <gusahlg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gharial: init at 0.2.0
Date: Thu, 28 May 2026 18:15:50 +0000
Message-ID: <525306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525306
X-GitHub-Login: gusahlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `gharial`, a River-based Wayland window manager, as a new package.

Gharial is intendended to act as a minimal and highly 'hackable' window manager layer on top of the non-monolithic river compositor. The package builds the Rust project from the upstream `v0.2.0` release and exposes the resulting binaries through nixpkgs.

Homepage: https://github.com/gusahlg/gharial

## Things done

* Built on platform:

  * [x] x86_64-linux
  * [ ] aarch64-linux
  * [ ] x86_64-darwin
  * [ ] aarch64-darwin
* Tested, as applicable:

  * [ ] [NixOS tests] in [nixos/tests].
  * [ ] [Package tests] at `passthru.tests`.
  * [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
* [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
* [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
* Nixpkgs Release Notes

  * [ ] Package update: when the change is major or breaking.
* NixOS Release Notes

  * [ ] Module addition: when adding a new NixOS module.
  * [ ] Module update: when the change is significant.
* [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
* [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525306
base-commit: 0c469218f349bb062e52649a0f709b77731a9401
