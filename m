From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop sjmackenzie
Date: Sat, 16 May 2026 12:46:56 +0000
Message-ID: <520897.patch.dfb5b27e2a4c@nixpkgs.nixlore.dev>
In-Reply-To: <520897@nixpkgs.nixlore.dev>
References: <520897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520897/commits/dfb5b27e2a4c990b24e421dc87fcd16fc57da611
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix         | 6 ------
 pkgs/by-name/es/es/package.nix          | 1 -
 pkgs/by-name/ha/hackrf/package.nix      | 2 +-
 pkgs/by-name/nd/ndn-cxx/package.nix     | 1 -
 pkgs/by-name/ze/zerotierone/package.nix | 1 -
 5 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cb8b35d2f483..d7ef2097fe70 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25601,12 +25601,6 @@
     githubId = 216167;
     name = "Steve Jones";
   };
-  sjmackenzie = {
-    email = "setori88@gmail.com";
-    github = "sjmackenzie";
-    githubId = 158321;
-    name = "Stewart Mackenzie";
-  };
   skaphi = {
     name = "Oskar Philipsson";
     email = "oskar.philipsson@gmail.com";
diff --git a/pkgs/by-name/es/es/package.nix b/pkgs/by-name/es/es/package.nix
index d9a04958c8a7..97e18adc3467 100644
--- a/pkgs/by-name/es/es/package.nix
+++ b/pkgs/by-name/es/es/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://wryun.github.io/es-shell/";
     license = lib.licenses.publicDomain;
     maintainers = with lib.maintainers; [
-      sjmackenzie
       ttuegel
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/ha/hackrf/package.nix b/pkgs/by-name/ha/hackrf/package.nix
index bb254df0d31e..12949a9f526c 100644
--- a/pkgs/by-name/ha/hackrf/package.nix
+++ b/pkgs/by-name/ha/hackrf/package.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://greatscottgadgets.com/hackrf/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ sjmackenzie ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/nd/ndn-cxx/package.nix b/pkgs/by-name/nd/ndn-cxx/package.nix
index 8ff76d9dfc61..eda2c1fdc6cb 100644
--- a/pkgs/by-name/nd/ndn-cxx/package.nix
+++ b/pkgs/by-name/nd/ndn-cxx/package.nix
@@ -79,7 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      sjmackenzie
       bertof
     ];
   };
diff --git a/pkgs/by-name/ze/zerotierone/package.nix b/pkgs/by-name/ze/zerotierone/package.nix
index d87f196690b3..965cebe76058 100644
--- a/pkgs/by-name/ze/zerotierone/package.nix
+++ b/pkgs/by-name/ze/zerotierone/package.nix
@@ -144,7 +144,6 @@ stdenv.mkDerivation {
     homepage = "https://www.zerotier.com";
     license = if enableUnfree then lib.licenses.unfree else lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      sjmackenzie
       zimbatm
       obadz
       danielfullmer
