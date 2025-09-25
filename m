From: "Michael De La Rue" <mddtig.mddlr@spamgourmet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-control-center & cinnamon-settings-daemon: remove xklavier dependency
Date: Thu, 25 Sep 2025 10:46:21 +0000
Message-ID: <446001.patch.8673827c1af9@nixpkgs.nixlore.dev>
In-Reply-To: <446001@nixpkgs.nixlore.dev>
References: <446001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446001/commits/8673827c1af946c772a971ef985ecbd50c2f6afe
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-control-center/package.nix  | 2 --
 pkgs/by-name/ci/cinnamon-settings-daemon/package.nix | 2 --
 2 files changed, 4 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
index 96f1e1a38059..66b957db7334 100644
--- a/pkgs/by-name/ci/cinnamon-control-center/package.nix
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -15,7 +15,6 @@
   libxkbfile,
   cinnamon-menus,
   libgnomekbd,
-  libxklavier,
   networkmanager,
   libgudev,
   libwacom,
@@ -53,7 +52,6 @@ stdenv.mkDerivation rec {
     libxml2
     polkit
     libgnomekbd
-    libxklavier
     colord
     libgudev
     libwacom
diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index 7a0753864cfb..6bab5b0d91db 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -10,7 +10,6 @@
   libcanberra-gtk3,
   libgnomekbd,
   libnotify,
-  libxklavier,
   wrapGAppsHook3,
   pkg-config,
   lib,
@@ -56,7 +55,6 @@ stdenv.mkDerivation rec {
     libcanberra-gtk3
     libgnomekbd
     libnotify
-    libxklavier
     systemd
     upower
     dconf
