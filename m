From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbear: 2026.91 -> 2026.92
Date: Tue, 07 Jul 2026 01:16:33 +0000
Message-ID: <539120.patch.158dcb400f95@nixpkgs.nixlore.dev>
In-Reply-To: <539120@nixpkgs.nixlore.dev>
References: <539120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539120/commits/158dcb400f95874e3e1257e55289b2dfbb858596
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dropbear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index 2474bc2e0fb9..0759322e1734 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -20,11 +20,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dropbear";
-  version = "2026.91";
+  version = "2026.92";
 
   src = fetchurl {
     url = "https://matt.ucc.asn.au/dropbear/releases/dropbear-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-3vqSRHWr9rwedKvAAXPka/3IBL1Hyq+hT1pO8Mx22jQ=";
+    sha256 = "sha256-kdy1I03o3qaN2CxVQRyfyYa0V6tYNyp4DuiocEGcL34=";
   };
 
   env.CFLAGS = lib.pipe (lib.attrNames dflags) [
