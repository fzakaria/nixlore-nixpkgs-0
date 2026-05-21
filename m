From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove kirikaza
Date: Thu, 21 May 2026 13:53:55 +0000
Message-ID: <522664.patch.c7b82f3fd854@nixpkgs.nixlore.dev>
In-Reply-To: <522664@nixpkgs.nixlore.dev>
References: <522664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522664/commits/c7b82f3fd8543eaf22738f393c744324403dd558
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ------
 pkgs/by-name/mo/moolticute/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9e88cfa3c165..c30c861dbc87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14374,12 +14374,6 @@
     githubId = 451835;
     name = "Kirill Elagin";
   };
-  kirikaza = {
-    email = "k@kirikaza.ru";
-    github = "kirikaza";
-    githubId = 804677;
-    name = "Kirill Kazakov";
-  };
   kirillrdy = {
     email = "kirillrdy@gmail.com";
     github = "kirillrdy";
diff --git a/pkgs/by-name/mo/moolticute/package.nix b/pkgs/by-name/mo/moolticute/package.nix
index dbcfa3829f0a..6f355da890e7 100644
--- a/pkgs/by-name/mo/moolticute/package.nix
+++ b/pkgs/by-name/mo/moolticute/package.nix
@@ -54,10 +54,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/mooltipass/moolticute";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      kirikaza
-      hughobrien
-    ];
+    maintainers = with lib.maintainers; [ hughobrien ];
     platforms = lib.platforms.linux;
   };
 }
