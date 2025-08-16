From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares-nixos-extensions: shrink assets
Date: Sat, 16 Aug 2025 14:26:15 +0000
Message-ID: <434243.patch.c1cff8190f39@nixpkgs.nixlore.dev>
In-Reply-To: <434243@nixpkgs.nixlore.dev>
References: <434243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434243/commits/c1cff8190f39270290a7824534a8e7ae5c1666f1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove Lumina because it compresses awfully and is currently unused.
All other images: magick mogrify -resize 1920x1080 -format jpg -quality 80 *.png
---
 .../src/branding/nixos/images/budgie.jpg      | Bin 0 -> 131762 bytes
 .../src/branding/nixos/images/budgie.png      | Bin 200072 -> 0 bytes
 .../src/branding/nixos/images/cinnamon.jpg    | Bin 0 -> 116277 bytes
 .../src/branding/nixos/images/cinnamon.png    | Bin 191725 -> 0 bytes
 .../src/branding/nixos/images/deepin.jpg      | Bin 0 -> 116652 bytes
 .../src/branding/nixos/images/deepin.png      | Bin 848192 -> 0 bytes
 .../branding/nixos/images/enlightenment.jpg   | Bin 0 -> 252002 bytes
 .../branding/nixos/images/enlightenment.png   | Bin 2265403 -> 0 bytes
 .../src/branding/nixos/images/gnome.jpg       | Bin 0 -> 123225 bytes
 .../src/branding/nixos/images/gnome.png       | Bin 980621 -> 0 bytes
 .../src/branding/nixos/images/lumina.png      | Bin 1849932 -> 0 bytes
 .../src/branding/nixos/images/lxqt.jpg        | Bin 0 -> 115247 bytes
 .../src/branding/nixos/images/lxqt.png        | Bin 264838 -> 0 bytes
 .../src/branding/nixos/images/mate.jpg        | Bin 0 -> 216681 bytes
 .../src/branding/nixos/images/mate.png        | Bin 1228529 -> 0 bytes
 .../src/branding/nixos/images/nodesktop.jpg   | Bin 0 -> 86270 bytes
 .../src/branding/nixos/images/nodesktop.png   | Bin 11726 -> 0 bytes
 .../src/branding/nixos/images/pantheon.jpg    | Bin 0 -> 243343 bytes
 .../src/branding/nixos/images/pantheon.png    | Bin 1710308 -> 0 bytes
 .../src/branding/nixos/images/plasma6.jpg     | Bin 0 -> 134848 bytes
 .../src/branding/nixos/images/plasma6.png     | Bin 662361 -> 0 bytes
 .../src/branding/nixos/images/xfce.jpg        | Bin 0 -> 129016 bytes
 .../src/branding/nixos/images/xfce.png        | Bin 275302 -> 0 bytes
 .../src/config/modules/packagechooser.conf    |  24 +++++++++---------
 24 files changed, 12 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.png
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lumina.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.png
 create mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.jpg
 delete mode 100644 pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.png

[nixlore: this patch is 16199363 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/budgie.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/cinnamon.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/deepin.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/enlightenment.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/gnome.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lumina.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lumina.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/lxqt.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/mate.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/nodesktop.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/pantheon.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/plasma6.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.jpg b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.jpg
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.png b/pkgs/by-name/ca/calamares-nixos-extensions/src/branding/nixos/images/xfce.png
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf

The whole patch: https://github.com/NixOS/nixpkgs/commit/c1cff8190f39270290a7824534a8e7ae5c1666f1.patch
