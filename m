From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aalib: add homepage
Date: Thu, 27 Aug 2026 00:59:20 +0000
Message-ID: <556877.patch.968391d12f6a@nixpkgs.nixlore.dev>
In-Reply-To: <556877@nixpkgs.nixlore.dev>
References: <556877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556877/commits/968391d12f6a0e72881dfba268309c254fe5845f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aalib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 463185c793d8..0669983b3321 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "ASCII art graphics library";
+    homepage = "https://aa-project.sourceforge.net/aalib";
     license = lib.licenses.lgpl2Plus; # multiple files have LGPL header with the "any later version"
     platforms = lib.platforms.unix;
   };
