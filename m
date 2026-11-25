From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dps8m: 3.1.0 -> 3.2.0
Date: Wed, 25 Nov 2026 12:44:08 +0000
Message-ID: <593043.patch.379da11b4e16@nixpkgs.nixlore.dev>
In-Reply-To: <593043@nixpkgs.nixlore.dev>
References: <593043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593043/commits/379da11b4e16bb9e9e79de67c2cd6315a992e0e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dps8m/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dps8m/package.nix b/pkgs/by-name/dp/dps8m/package.nix
index b090321428ae..4d66a24dd43e 100644
--- a/pkgs/by-name/dp/dps8m/package.nix
+++ b/pkgs/by-name/dp/dps8m/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dps8m";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitLab {
     owner = "dps8m";
     repo = "dps8m";
     rev = "R${finalAttrs.version}";
-    hash = "sha256-2PTL9C1sV+UTZibjyxBkQh9Y1xqwawNPwWL4eX0ilvU=";
+    hash = "sha256-QbOHmV+QShy/JKcw1xmaVZTsdCgmDLtFsO8+axaFYnQ=";
     fetchSubmodules = true;
   };
 
