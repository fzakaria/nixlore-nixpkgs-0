From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.keyboard-layout-osd: 3 -> 5
Date: Sun, 22 Nov 2026 21:18:49 +0000
Message-ID: <591858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591858
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Keyboard Layout OSD 3 → 5 from GNOME Extensions.
Adds GNOME Shell 51 support and a fixes the layout indicator disappearing over fullscreen apps.

- [Upstream v5 release notes](https://github.com/gruvery-systems/keyboard-layout-osd/releases/tag/v5)
- [GNOME Extensions listing](https://extensions.gnome.org/extension/10919/keyboard-layout-osd/)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`nix build -f . gnomeExtensions.keyboard-layout-osd`)
- [x] Verified that the extension index selects v5 for GNOME Shell 50 and 51.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591858
base-commit: 1e4fd24cea26e2067464c9dffcf9b64810e2d2d3
