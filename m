From: "Kevin Tran" <happy.ice3751@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename 1000teslas to sledgehammervampire
Date: Tue, 07 Jul 2026 09:50:10 +0000
Message-ID: <539215.patch.16718513b562@nixpkgs.nixlore.dev>
In-Reply-To: <539215@nixpkgs.nixlore.dev>
References: <539215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539215/commits/16718513b562591ea31d2587f9071fa837444f7b
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 10 +++++-----
 pkgs/by-name/kd/kddockwidgets/package.nix  |  2 +-
 pkgs/by-name/ru/rustc-demangle/package.nix |  2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 408d0e11ef17..fea870ae0a55 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -169,11 +169,6 @@
     githubId = 791309;
     name = "Jan Hrnko";
   };
-  _1000teslas = {
-    name = "Kevin Tran";
-    github = "sledgehammervampire";
-    githubId = 47207223;
-  };
   _13621 = {
     name = "13621";
     github = "13621";
@@ -26131,6 +26126,11 @@
     githubId = 20123683;
     name = "Shenleban Tongying";
   };
+  sledgehammervampire = {
+    name = "Kevin Tran";
+    github = "sledgehammervampire";
+    githubId = 47207223;
+  };
   sleexyz = {
     email = "freshdried@gmail.com";
     github = "sleexyz";
diff --git a/pkgs/by-name/kd/kddockwidgets/package.nix b/pkgs/by-name/kd/kddockwidgets/package.nix
index 4efc159da341..2e2c69508b58 100644
--- a/pkgs/by-name/kd/kddockwidgets/package.nix
+++ b/pkgs/by-name/kd/kddockwidgets/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Only
     ];
     maintainers = with lib.maintainers; [
-      _1000teslas
+      sledgehammervampire
       tmarkus
     ];
   };
diff --git a/pkgs/by-name/ru/rustc-demangle/package.nix b/pkgs/by-name/ru/rustc-demangle/package.nix
index d1b71ce87baf..35f29e7631d8 100644
--- a/pkgs/by-name/ru/rustc-demangle/package.nix
+++ b/pkgs/by-name/ru/rustc-demangle/package.nix
@@ -44,6 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ _1000teslas ];
+    maintainers = with lib.maintainers; [ sledgehammervampire ];
   };
 })
