From: "EmanuelM153" <EmanuelM153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-adventure: 1.20 -> 1.22
Date: Sat, 15 Aug 2026 16:48:36 +0000
Message-ID: <553033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553033
X-GitHub-Login: EmanuelM153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/esr/open-adventure/-/raw/master/NEWS.adoc

Nix changes
- Added automatic package updates with nix-update-script
- Moved pyyaml from buildInputs to nativeBuildInputs

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

- Reviewed points:
   - [X] package name fits guidelines
   - [X] package version fits guidelines
   - [X] package builds on x86_64-linux
   - [X] executables tested on x86_64-linux
   - [X] any change of upstream are verified
   - [X] the motives for any special packaging choices are documented
   - [ ] all depending packages build
   - [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
   - [ ] patches that are remotely available are fetched rather than vendored

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553033
base-commit: 50f18bebc147cefe5fa47d05a1ef944fb040eafb
