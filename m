From: "Gustlik501" <Gustlik501@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cwal: init at 0.41.0
Date: Thu, 05 Mar 2026 18:29:34 +0000
Message-ID: <496963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496963
X-GitHub-Login: Gustlik501
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `cwal` at `0.4.1` (`pkgs/by-name/cw/cwal`), a pywal-like color palette generator written in C.

Also added myself as pkg maintainer since project is kind of niche.

Repo: https://github.com/nitinbhat972/cwal
Changelog/release: https://github.com/nitinbhat972/cwal/releases/tag/v0.4.1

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/496963
base-commit: d2acf504d602c98f5ec2518dacea4f35e5a4e50f
