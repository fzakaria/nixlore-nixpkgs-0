From: "chris montgomery" <chmont@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename github user "astratagem" to "montchr"
Date: Mon, 05 Oct 2026 21:16:12 +0000
Message-ID: <570632.patch.e61fad47efd2@nixpkgs.nixlore.dev>
In-Reply-To: <570632@nixpkgs.nixlore.dev>
References: <570632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570632/commits/e61fad47efd236f4e3c86b5e8c6d26d999457b58
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 14 +++++++-------
 pkgs/by-name/as/ast-grep/package.nix              |  2 +-
 pkgs/by-name/io/iosevka-bin/package.nix           |  2 +-
 pkgs/development/python-modules/beets/default.nix |  2 +-
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f3254c6d38d6..85d0a6c6dc3e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2714,13 +2714,6 @@
     name = "Noa Virellia";
     matrix = "@mikiiki:matrix.org";
   };
-  astratagem = {
-    name = "Chris Montgomery";
-    email = "chmont@protonmail.com";
-    github = "astratagem";
-    githubId = 1757914;
-    keys = [ { fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3"; } ];
-  };
   astro = {
     email = "astro@spaceboyz.net";
     github = "astro";
@@ -19654,6 +19647,13 @@
     githubId = 249317;
     name = "montag451";
   };
+  montchr = {
+    name = "Chris Montgomery";
+    email = "chmont@protonmail.com";
+    github = "montchr";
+    githubId = 1757914;
+    keys = [ { fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3"; } ];
+  };
   moody = {
     email = "moody@posixcafe.org";
     github = "majiru";
diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index 24b798ece642..8d29d1151a3b 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       xiaoxiangmoe
-      astratagem
+      montchr
       lord-valen
       cafkafk
     ];
diff --git a/pkgs/by-name/io/iosevka-bin/package.nix b/pkgs/by-name/io/iosevka-bin/package.nix
index c2f91aceaac6..6709a3f10dac 100644
--- a/pkgs/by-name/io/iosevka-bin/package.nix
+++ b/pkgs/by-name/io/iosevka-bin/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       platforms
       ;
     maintainers = with lib.maintainers; [
-      astratagem
+      montchr
     ];
   };
 
diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index f4747e6363e3..c3b864737380 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -571,7 +571,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://beets.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      astratagem
+      montchr
       doronbehar
       lovesegfault
       pjones
