From: "Jesssullivan" <Jesssullivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] unnaturalscrollwheels: 1.3.0 -> 1.4.0
Date: Tue, 05 May 2026 02:27:05 +0000
Message-ID: <516711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516711
X-GitHub-Login: Jesssullivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `unnaturalscrollwheels` from 1.3.0 to 1.4.0 — the first notarized release ([changelog](https://github.com/ther0n/UnnaturalScrollWheels/releases/tag/1.4.0)), published 2026-04-03 with macOS Tahoe support.

Also adds `nix-update-script`, `meta.changelog`, migrates `sha256` → SRI `hash`, and adds me as co-maintainer.

### Signing identity

The 1.4.0 DMG is signed by **Dan Oak (Team ID `VH8UL6UKQL`)**, not the original ther0n team. ther0n acknowledged this in [issue #111](https://github.com/ther0n/UnnaturalScrollWheels/issues/111):

> *"1.4.0 is fully notarized... Older versions were signed by me, and the newest versions signed by @do4k."*

### Tested

- Built on `aarch64-darwin`.
- `codesign --verify --deep --strict` and `xcrun stapler validate` pass against the build output.
- Launches; menu bar item appears; accessibility prompt fires.

Let me know if I am missing anything here, I just recently noticed there is a nixpkg available for `unnaturalscrollwheels`.  

Also, glad to keep this package from up to date @emilytrau -- all the macs in my lab get `unnaturalscrollwheels` treatment and will for the foreseeable future ... alas the macos builds must go on  👀 


---

### Edits:

- **Added [PR template](https://github.com/NixOS/nixpkgs/pull/516711#pullrequestreview-4426653403)**
- **FWIW, these two small commits, prose & PR made by a human, thanks for the pointer to the updated LLM Policy**  @sportshead 👍 

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  
— Jess

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516711
base-commit: bc57abace07689cfd34203aa5fb4027514895987
