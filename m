From: "0rgl" <0rgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nordend: init at 0.15.1
Date: Thu, 03 Dec 2026 13:32:38 +0000
Message-ID: <597060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060
X-GitHub-Login: 0rgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203133238.VUZsDjO5kcFDvbcw3SGMl5nhGp4yca8LrBsSoW-1Pk4@z>

### Description

Adds [Nordend](https://github.com/0rgl/nordend-fm) 0.15.1, a fast, native C++20 Wayland file manager (GLES 3.00, no GTK/Qt/GLib) designed for photographers and large directories, with raw/DNG/TIFF/JXL/WebP previews, Quick Look, `xdg-desktop-portal` file chooser, archive browsing, batch rename, and a built-in Disk Usage analyzer.

- Packaged in `pkgs/by-name/no/nordend/package.nix` following `finalAttrs` and `strictDeps = true`.
- Includes `passthru.updateScript = nix-update-script { };`.
- Upstream CI builds and tests the Nix package on every push (`nix` job).

### Things done

- [x] Tested via upstream Nix CI on `x86_64-linux`
- [x] Verified `fetchFromGitHub` SRI hash against `v0.15.1` tag
- [x] Formatted according to nixpkgs conventions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597060
base-commit: 7d26b50821033c791dc15ad0072477eaf9ad7563
