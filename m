From: "FrozenOverTheMoon" <FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] chronicler: init at 0.56.3-alpha
Date: Fri, 24 Jul 2026 21:07:49 +0000
Message-ID: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
This PR initializes 'chronicler' at version '0.56.3-alpha'. It supercedes #495625 .

Chronicler is a free, offline worldbuilding tool and local wiki for writers and RPG creators. 

Homepage: https://chronicler.pro/

**Changes from previous attempt (#495625):**
- Updated version from 0.47.0 to 0.56.3-alpha.
- Moved to the modern 'pkgs/by-name' directory structure.
- Fixed the unstable PolyForm Shield license URL by using a stable, tag-specific Github raw link.
- Added @enderfare and myself to the maintainers list.
- Expanded 'buildInputs' to include missing Tauri/GTK dependencies to ensure the binary launches correctly on NixOS. 
 
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Verified that `./result/bin/chronicler` launches correctly on NixOS Unstable.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545388
base-commit: 6c8710c4022a64a0aefea6988e8b1e3fbd88ad60
