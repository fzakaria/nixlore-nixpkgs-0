From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epic-games-launcher: 0.121.0 -> 0.122.0
Date: Wed, 25 Nov 2026 12:47:08 +0000
Message-ID: <593047.patch.0ef8bc1d4f63@nixpkgs.nixlore.dev>
In-Reply-To: <593047@nixpkgs.nixlore.dev>
References: <593047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593047/commits/0ef8bc1d4f63fd5c0cf56e8951a8fd1cc598a12b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epic-games-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
index 7d68704c4848..4dee85ce7420 100644
--- a/pkgs/by-name/ep/epic-games-launcher/package.nix
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "epic-games-launcher";
-  version = "0.121.0";
+  version = "0.122.0";
   # Build identifier that upstream appends to the version in the download path
-  build = "g81137b1";
+  build = "g2109121";
 
   src = fetchurl {
     url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.deb";
-    hash = "sha256-3qWM3eoBiEL47qbJVJ/qnJt3i89Fh13gBfaN7Bdekok=";
+    hash = "sha256-EVmUJ1njL9zMUloqTJmPjMTnzXYgrM5QGt4kLVCO+RU=";
   };
 
   # The EOS SDK can't be packaged separately, as it's only downloadable behind a login.
