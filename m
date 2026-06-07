From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postrsd: adopt
Date: Sun, 07 Jun 2026 19:19:04 +0000
Message-ID: <529230.patch.5fd7b6365b82@nixpkgs.nixlore.dev>
In-Reply-To: <529230@nixpkgs.nixlore.dev>
References: <529230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529230/commits/5fd7b6365b82b2a44676d519386bf6e7172cf25c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postsrsd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/postsrsd/package.nix b/pkgs/by-name/po/postsrsd/package.nix
index bca74e3c5139..2cfdf214d631 100644
--- a/pkgs/by-name/po/postsrsd/package.nix
+++ b/pkgs/by-name/po/postsrsd/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "postsrsd";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.hexa ];
   };
 })
