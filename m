From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] epic-games-launcher: 0.122.0 -> 0.129.0
Date: Sun, 06 Dec 2026 01:25:59 +0000
Message-ID: <598162.patch.a84071c66c48@nixpkgs.nixlore.dev>
In-Reply-To: <598162@nixpkgs.nixlore.dev>
References: <598162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598162/commits/a84071c66c48e1cd759bed6f0575de7934cb1953
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73bb85d498ef6196000db789cc00eb8a71f5f196)
---
 pkgs/by-name/ep/epic-games-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
index 4dee85ce7420..2c957e44edb3 100644
--- a/pkgs/by-name/ep/epic-games-launcher/package.nix
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "epic-games-launcher";
-  version = "0.122.0";
+  version = "0.129.0";
   # Build identifier that upstream appends to the version in the download path
-  build = "g2109121";
+  build = "gd00e274";
 
   src = fetchurl {
     url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.deb";
-    hash = "sha256-EVmUJ1njL9zMUloqTJmPjMTnzXYgrM5QGt4kLVCO+RU=";
+    hash = "sha256-D5FkMIiRNiqvo3/W8OG5pxYjzop4G8yHWlGiTIJ0Ryk=";
   };
 
   # The EOS SDK can't be packaged separately, as it's only downloadable behind a login.
