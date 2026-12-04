From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epic-games-launcher: 0.122.0 -> 0.127.0
Date: Fri, 04 Dec 2026 05:41:26 +0000
Message-ID: <597353.patch.eb93b255cc1f@nixpkgs.nixlore.dev>
In-Reply-To: <597353@nixpkgs.nixlore.dev>
References: <597353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597353/commits/eb93b255cc1f9a9f469aa532500b4fd5143a4841
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epic-games-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
index 4dee85ce7420..ddb4dcd90ac2 100644
--- a/pkgs/by-name/ep/epic-games-launcher/package.nix
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "epic-games-launcher";
-  version = "0.122.0";
+  version = "0.127.0";
   # Build identifier that upstream appends to the version in the download path
-  build = "g2109121";
+  build = "gc5cf008";
 
   src = fetchurl {
     url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.deb";
-    hash = "sha256-EVmUJ1njL9zMUloqTJmPjMTnzXYgrM5QGt4kLVCO+RU=";
+    hash = "sha256-JwnWF6nRKBdjOgPq731xD/EGrSW4RhhoG3ybaa0D4EE=";
   };
 
   # The EOS SDK can't be packaged separately, as it's only downloadable behind a login.
