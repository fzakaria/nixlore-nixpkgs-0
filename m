From: "1dragon-xyz" <1dragon-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tomodorange: init at 0.1.2
Date: Wed, 13 May 2026 10:24:44 +0000
Message-ID: <519743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519743
X-GitHub-Login: 1dragon-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds **TomodOrange**, a native COSMIC™ desktop Pomodoro timer built with Rust (`libcosmic`).

- Upstream repository: https://github.com/1dragon-xyz/tomodorange
- Release: https://github.com/1dragon-xyz/tomodorange/releases/tag/v0.1.2
- Updated to `0.1.2`, switched to `libcosmicAppHook` with required dependencies (`alsa-lib`, `dbus`, `expat`, `fontconfig`, `freetype`), enabled `__structuredAttrs = true;`, added `postInstall` for `.desktop`/icon/metainfo, and replaced placeholder hashes with verified hashes built against `nixos-unstable`.
- AI-assisted packaging update (verified via `nix-build` on `x86_64-linux`).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519743
base-commit: 2f709feb66d0263def740441d306387ea4fabdfc
