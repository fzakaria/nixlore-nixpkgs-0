From: "viitorags" <viitorags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pokemon-colorscripts: init at 0-unstable-2024-10-19
Date: Mon, 04 Aug 2025 19:11:27 +0000
Message-ID: <431000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431000
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This PR adds the new package `pokemon-colorscripts`.**

It's a collection of scripts that display Pokémon sprites with colors in the terminal.  
**Homepage:** https://gitlab.com/phoneybadger/pokemon-colorscripts

---

### Things done

- [x] Built on platform(s):
  - [x] `x86_64-linux`
  - [ ] `aarch64-linux`
  - [ ] `x86_64-darwin`
  - [ ] `aarch64-darwin`

- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`

- [x] Tested, as applicable:
  - [ ] NixOS test(s)
  - [ ] package tests  
    *(or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test))*
  - [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - [ ] Made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package)
  - [ ] Tested compilation of all packages that depend on this change using  
    ```bash
    nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
    ```  
    *(Note: all changes have to be committed. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage))*

---

### Nixpkgs 25.11 Release Notes  
*(or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) release notes)*

- [ ] **(Package updates)** Added a release notes entry if the change is major or breaking  
- [ ] **(Module updates)** Added a release notes entry if the change is significant  
- [ ] **(Module addition)** Added a release notes entry if adding a new NixOS module

---

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/431000
base-commit: 132e42f1b3d358262125db374a9abe34a87abbe0
