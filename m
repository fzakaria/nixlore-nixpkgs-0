From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] defaultbrowser: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:38 +0000
Message-ID: <578179.patch.a289f2af5ddd@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/a289f2af5dddfab5d1223c7c44160d0e618e5b45
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defaultbrowser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/defaultbrowser/package.nix b/pkgs/by-name/de/defaultbrowser/package.nix
index 259416b9e8b3..aeb207e39957 100644
--- a/pkgs/by-name/de/defaultbrowser/package.nix
+++ b/pkgs/by-name/de/defaultbrowser/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     description = "Command line tool for getting and setting a default browser (HTTP handler) in Mac OS X";
     homepage = "https://github.com/kerma/defaultbrowser";
     platforms = lib.platforms.darwin;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     license = lib.licenses.mit;
   };
 }
