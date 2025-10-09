From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop schneefux
Date: Thu, 09 Oct 2025 23:43:30 +0000
Message-ID: <450491.patch.792d7e78a2d8@nixpkgs.nixlore.dev>
In-Reply-To: <450491@nixpkgs.nixlore.dev>
References: <450491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450491/commits/792d7e78a2d8ee1a579cbf0957d20601d9d639ab
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/applications/networking/znc/default.nix       | 1 -
 pkgs/applications/networking/znc/modules.nix       | 1 -
 pkgs/by-name/hu/hugo/package.nix                   | 1 -
 pkgs/by-name/me/metabase/package.nix               | 1 -
 pkgs/by-name/pf/pflogsumm/package.nix              | 2 +-
 pkgs/by-name/sh/shaarli/package.nix                | 2 +-
 pkgs/by-name/uw/uwsgi/package.nix                  | 1 -
 pkgs/by-name/wa/wallabag/package.nix               | 2 +-
 pkgs/development/python-modules/httpie/default.nix | 1 -
 10 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8cb67d57b53f..f11b35233c88 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23108,12 +23108,6 @@
     github = "schmittlauch";
     githubId = 1479555;
   };
-  schneefux = {
-    email = "schneefux+nixos_pkg@schneefux.xyz";
-    github = "schneefux";
-    githubId = 15379000;
-    name = "schneefux";
-  };
   schnow265 = {
     email = "thesnowbox@icloud.com";
     github = "schnow265";
diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 982b7d9cbc32..74715c49c1a4 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Advanced IRC bouncer";
     homepage = "https://wiki.znc.in/ZNC";
     maintainers = with lib.maintainers; [
-      schneefux
       lnl7
     ];
     license = lib.licenses.asl20;
diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
index 70cea47dcae3..ebd32c7f8b0a 100644
--- a/pkgs/applications/networking/znc/modules.nix
+++ b/pkgs/applications/networking/znc/modules.nix
@@ -238,7 +238,6 @@ in
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
         offline
-        schneefux
       ];
     };
   };
diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index c3025ffab3bb..86765c23c59c 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -81,7 +81,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "hugo";
     maintainers = with lib.maintainers; [
-      schneefux
       Br1ght0ne
       Frostman
     ];
diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index 86758bec6b16..f1102925c3bc 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.agpl3Only;
     platforms = platforms.all;
     maintainers = with maintainers; [
-      schneefux
       thoughtpolice
       mmahut
     ];
diff --git a/pkgs/by-name/pf/pflogsumm/package.nix b/pkgs/by-name/pf/pflogsumm/package.nix
index bc5624b52e83..e4cee6603ad6 100644
--- a/pkgs/by-name/pf/pflogsumm/package.nix
+++ b/pkgs/by-name/pf/pflogsumm/package.nix
@@ -34,7 +34,7 @@ perlPackages.buildPerlPackage rec {
 
   meta = {
     homepage = "http://jimsun.linxnet.com/postfix_contrib.html";
-    maintainers = with lib.maintainers; [ schneefux ];
+    maintainers = [ ];
     description = "Postfix activity overview";
     mainProgram = "pflogsumm";
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/sh/shaarli/package.nix b/pkgs/by-name/sh/shaarli/package.nix
index 5c07339d2761..eb53d982aa02 100644
--- a/pkgs/by-name/sh/shaarli/package.nix
+++ b/pkgs/by-name/sh/shaarli/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     description = "Personal, minimalist, super-fast, database free, bookmarking service";
     license = licenses.gpl3Plus;
     homepage = "https://github.com/shaarli/Shaarli";
-    maintainers = with maintainers; [ schneefux ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/uw/uwsgi/package.nix b/pkgs/by-name/uw/uwsgi/package.nix
index f5c5e3917ea8..6886ba53cae8 100644
--- a/pkgs/by-name/uw/uwsgi/package.nix
+++ b/pkgs/by-name/uw/uwsgi/package.nix
@@ -185,7 +185,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://uwsgi-docs.readthedocs.org/en/latest/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      schneefux
       globin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/wa/wallabag/package.nix b/pkgs/by-name/wa/wallabag/package.nix
index 78b12de61204..9b9f63243817 100644
--- a/pkgs/by-name/wa/wallabag/package.nix
+++ b/pkgs/by-name/wa/wallabag/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     homepage = "https://wallabag.org";
     changelog = "https://github.com/wallabag/wallabag/releases/tag/${version}";
-    maintainers = with lib.maintainers; [ schneefux ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index 5e9aa84435df..6988642bef4d 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -120,7 +120,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       antono
       relrod
-      schneefux
     ];
   };
 }
