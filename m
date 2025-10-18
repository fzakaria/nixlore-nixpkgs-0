From: "gunererd" <gunererd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] helix-health: init at 1.0.3
Date: Sat, 18 Oct 2025 14:51:30 +0000
Message-ID: <453245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453245
X-GitHub-Login: gunererd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds helix-health, an interactive TUI for viewing and searching Helix editor's health information.

  - **Homepage:** https://github.com/gunererd/helix-health
  - **License:** MIT
  - **Runtime dependency:** helix (handled via wrapProgram)
  
Note: Package includes a temporary workaround to use Go 1.25.1 instead of the required 1.25.2, as
  nixpkgs doesn't have Go 1.25.2 yet. This is safe as the functionality is compatible between these minor
  versions.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/453245
base-commit: e499fc644f6f54a70aad823666651845e8163d7a
