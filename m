From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] maintainers: drop math-42
Date: Tue, 25 Nov 2025 18:48:20 +0000
Message-ID: <465018.patch.668b52ce8765@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/668b52ce876569968ffac6429e92d6ccee738e39
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023.
---
 maintainers/maintainer-list.nix                      | 6 ------
 pkgs/by-name/ca/capitaine-cursors-themed/package.nix | 1 -
 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix        | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1307214f2052..23846f3406a2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16188,12 +16188,6 @@
       }
     ];
   };
-  math-42 = {
-    email = "matheus.4200@gmail.com";
-    github = "Math-42";
-    githubId = 43853194;
-    name = "Matheus Vieira";
-  };
   mathiassven = {
     email = "github@mathiassven.com";
     github = "MathiasSven";
diff --git a/pkgs/by-name/ca/capitaine-cursors-themed/package.nix b/pkgs/by-name/ca/capitaine-cursors-themed/package.nix
index c2e39c68664b..d95779fec79f 100644
--- a/pkgs/by-name/ca/capitaine-cursors-themed/package.nix
+++ b/pkgs/by-name/ca/capitaine-cursors-themed/package.nix
@@ -28,6 +28,5 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/sainnhe/capitaine-cursors";
     license = licenses.lgpl3Only;
     platforms = platforms.unix;
-    maintainers = [ maintainers.math-42 ];
   };
 }
diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
index 61a638bc6447..03e4930bb289 100644
--- a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
@@ -115,7 +115,6 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [
         luftmensch-luftmensch
-        math-42
         d3vil0p3r
       ];
     };
