From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] google-fonts: adopt
Date: Sat, 18 Apr 2026 10:27:20 +0000
Message-ID: <511127.patch.fb2d5522e9f5@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127/commits/fb2d5522e9f504862eb532ec9cf6a34b158cca05
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts-full/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/google-fonts-full/package.nix b/pkgs/by-name/go/google-fonts-full/package.nix
index 36954df1f607..a0e335f2be81 100644
--- a/pkgs/by-name/go/google-fonts-full/package.nix
+++ b/pkgs/by-name/go/google-fonts-full/package.nix
@@ -55,6 +55,7 @@ let
   metaBase = {
     downloadPage = "https://github.com/google/fonts";
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    maintainers = [ lib.maintainers.thunze ];
     platforms = lib.platforms.all;
   };
 
