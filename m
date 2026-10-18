From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome51Extensions: init
Date: Sun, 18 Oct 2026 10:00:57 +0000
Message-ID: <575552.patch.65f55d1613ba@nixpkgs.nixlore.dev>
In-Reply-To: <575552@nixpkgs.nixlore.dev>
References: <575552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575552/commits/65f55d1613bab2dcbd3af2a38a69bd3b089e9200
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |    4 +
 pkgs/desktops/gnome/extensions/default.nix    |    1 +
 .../gnome/extensions/extensionRenames.nix     |    3 +
 .../desktops/gnome/extensions/extensions.json | 2437 ++++++++++-------
 .../gnome/extensions/update-extensions.py     |    1 +
 pkgs/top-level/all-packages.nix               |    1 +
 6 files changed, 1514 insertions(+), 933 deletions(-)

[nixlore: this patch is 3476364 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/65f55d1613bab2dcbd3af2a38a69bd3b089e9200.patch
