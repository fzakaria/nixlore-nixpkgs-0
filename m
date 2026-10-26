From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlas-file-manager: 1.2.0 -> 1.3.1
Date: Mon, 26 Oct 2026 17:39:43 +0000
Message-ID: <579311.patch.33ab0c9dc76e@nixpkgs.nixlore.dev>
In-Reply-To: <579311@nixpkgs.nixlore.dev>
References: <579311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579311/commits/33ab0c9dc76ed380c0210887fc76bc98e61b87d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlas-file-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atlas-file-manager/package.nix b/pkgs/by-name/at/atlas-file-manager/package.nix
index f3fe0ab39784..48161e3533f4 100644
--- a/pkgs/by-name/at/atlas-file-manager/package.nix
+++ b/pkgs/by-name/at/atlas-file-manager/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atlas-file-manager";
-  version = "1.2.0";
+  version = "1.3.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AstraSuite";
     repo = "Atlas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l/jdB90oPVxFG5LlylQxYskYJN+av+MGjiy4jh5Il6s=";
+    hash = "sha256-6rTlEs/9qHgc+ARVhPiwVwDDePYiMTuKu20NqRhO3SE=";
   };
 
   postPatch = ''
