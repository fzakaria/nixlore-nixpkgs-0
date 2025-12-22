From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmsman: 4.0.2 -> 4.0.3
Date: Mon, 22 Dec 2025 04:48:31 +0000
Message-ID: <473168.patch.e4f5c9eb8293@nixpkgs.nixlore.dev>
In-Reply-To: <473168@nixpkgs.nixlore.dev>
References: <473168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473168/commits/e4f5c9eb8293ef0839526eb63ab3781160badbca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmsman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/helmsman/package.nix b/pkgs/by-name/he/helmsman/package.nix
index 5ebc69b14c4a..06cb34aa486d 100644
--- a/pkgs/by-name/he/helmsman/package.nix
+++ b/pkgs/by-name/he/helmsman/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "helmsman";
-  version = "4.0.2";
+  version = "4.0.3";
 
   src = fetchFromGitHub {
     owner = "mkubaczyk";
     repo = "helmsman";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-URIJLt2LshtNwZ7xA/YAtYovL5FQJIIBs//P3JHSpA4=";
+    sha256 = "sha256-gaX9Pa5p/zqKLfEUVTKd3tIYX5DkndyVmuZBG5rT4qs=";
   };
 
   subPackages = [ "cmd/helmsman" ];
