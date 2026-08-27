From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] aalib: fix license
Date: Thu, 27 Aug 2026 00:59:19 +0000
Message-ID: <556877.patch.03e55b104fd5@nixpkgs.nixlore.dev>
In-Reply-To: <556877@nixpkgs.nixlore.dev>
References: <556877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556877/commits/03e55b104fd5823b07d5f2205a31b7c21523d167
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aalib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 11ae96ad5986..463185c793d8 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "ASCII art graphics library";
+    license = lib.licenses.lgpl2Plus; # multiple files have LGPL header with the "any later version"
     platforms = lib.platforms.unix;
-    license = lib.licenses.lgpl2;
   };
 })
