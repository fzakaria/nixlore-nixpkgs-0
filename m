From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phosh: move module out of xserver
Date: Fri, 13 Mar 2026 15:42:08 +0000
Message-ID: <499593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499593
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phosh is a wayland desktop manager, but its NixOS module is in `nixos/modules/services/x11/desktop-managers/phosh.nix` and its options are under `services.xserver.desktopManager.phosh`. That's confusing, would be good to to move those out of x11/xserver.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499593
