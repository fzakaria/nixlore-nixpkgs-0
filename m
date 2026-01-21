From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unixODBC: 2.3.12 -> 2.3.14
Date: Wed, 21 Jan 2026 01:43:03 +0000
Message-ID: <482147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482147
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update unixODBC from 2.3.12 to 2.3.14.

**Changes:**
- Version bump: 2.3.12 → 2.3.14
- Add GitHub releases as primary source URL (tag format changed from `2.3.12` to `v2.3.13` starting with 2.3.13)
- Enable `nix-update-script` for automated updates
- Keep official website/FTP as fallback sources

**Release notes:** https://github.com/lurcher/unixODBC/releases/tag/v2.3.14

## Things done

- [x] Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-trivial changes: verified the build result (e.g., ran executables)
- [ ] Tested in a NixOS VM or container (for module changes)
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
- [x] Read the [Nixpkgs contribution guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [ ] This PR has an associated Hydra build (add the `2.status: merge-ready` label to start a build)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482147
base-commit: fbcf1ab208ef5a5c398bd8a0feaa2035f3aab44f
