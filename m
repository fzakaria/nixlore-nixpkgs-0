From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] aalib: adopt
Date: Thu, 27 Aug 2026 00:59:21 +0000
Message-ID: <556877.patch.03685cd2f7b8@nixpkgs.nixlore.dev>
In-Reply-To: <556877@nixpkgs.nixlore.dev>
References: <556877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556877/commits/03685cd2f7b81d9244a4efe76b04205492e30670
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aa/aalib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 0669983b3321..6d7889301b10 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "ASCII art graphics library";
     homepage = "https://aa-project.sourceforge.net/aalib";
     license = lib.licenses.lgpl2Plus; # multiple files have LGPL header with the "any later version"
+    maintainers = [ lib.maintainers.quantenzitrone ];
     platforms = lib.platforms.unix;
   };
 })
