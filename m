From: "Nils-Ritter" <Nils-Ritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] helium-browser: init at 0.11.3.2
Date: Sat, 09 May 2026 10:45:54 +0000
Message-ID: <518351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518351
X-GitHub-Login: Nils-Ritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds Helium Browser, a privacy-focused Chromium-based web browser with built-in ad-blocking, tracker protection, and zero telemetry. It is packaged as an AppImage wrapped with Nix dependencies.

- Homepage: [helium.computer](https://helium.computer/)
- Upstream: [imputnet/helium-linux](https://github.com/imputnet/helium-linux/)

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] Tested with `nix-shell -p helium-browser --run "helium-browser"`: launches correctly and supports basic browsing
- [X] Tested with `nix build`: builds successfully
- [X] Added `meta.maintainers` for myself

###### Existing packages

No existing Helium package in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518351
base-commit: 99c26946820a39875e69eaa1207d33eb8b862948
