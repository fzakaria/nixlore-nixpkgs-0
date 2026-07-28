From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nxv: 0.6.0 -> 0.6.1
Date: Tue, 28 Jul 2026 15:46:51 +0000
Message-ID: <546738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546738
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch release follow-up to #544893.

Diff: https://github.com/utensils/nxv/compare/v0.6.0...v0.6.1
Changelog: https://github.com/utensils/nxv/blob/v0.6.1/CHANGELOG.md

Supersedes #514996, which diffs against the pre-0.6.0 file (it would reintroduce `fetchSubmodules = true`, dropped in 0.6.0 since the vestigial submodule was removed upstream).

cc @yzhou216 (co-maintainer)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [x] Package tests, including when applicable:
    - [x] Tests exercised by the build (`checkPhase`) and `versionCheckHook`
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (`nxv --version`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs as applicable.

This PR was made with AI assistance (Claude Code); commits carry `Assisted-by:` trailers and were reviewed by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546738
base-commit: 023b63b43493cdc3f8fff8261c105418171fb305
