From: "MattiasKockum" <MattiasKockum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] udock2: init at unstable-2023-09-18
Date: Sun, 31 May 2026 15:48:19 +0000
Message-ID: <526401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526401
X-GitHub-Login: MattiasKockum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: [Udock2](https://gitlab.com/Udock/Udock2), an interactive multibody protein-protein docking system for visualizing and manipulating protein complexes in real-time.

Homepage: http://udock.fr

License: CC-BY-NC-SA-3.0 (unfree)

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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526401
base-commit: 3b5ec87c520b3f3f890c439da30b9fc3f7e173d3
