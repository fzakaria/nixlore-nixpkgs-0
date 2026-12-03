From: "0rgl" <0rgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nordend: init at 0.16.0
Date: Thu, 03 Dec 2026 13:32:38 +0000
Message-ID: <597060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060
X-GitHub-Login: 0rgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203133238.JQrllBTaZIZXzijm7XVScBc5jHtGVjvpuppoAaMmyoA@z>

[Nordend](https://github.com/0rgl/nordend-fm) 0.16.0, a fast and safe native C++20 Wayland file manager (GLES 3.00, no GTK/Qt/GLib) designed for photographers and large directories, with raw/DNG/TIFF/JXL/WebP previews, Quick Look, `xdg-desktop-portal` file chooser, archive browsing, split view, batch rename, and a built-in disk usage analyzer.

## Things done

- [z ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [z ] Follows the [automation/AI policy].
- Built on platform:
  - [z ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [z ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597060
base-commit: c2f54eeae15967b51473f54550c287151d3a4a11
