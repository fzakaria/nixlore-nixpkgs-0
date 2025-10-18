From: "Ralph Feltis" <rfeltis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add rfeltis
Date: Sat, 18 Oct 2025 20:29:06 +0000
Message-ID: <453318.patch.2d49a379b03a@nixpkgs.nixlore.dev>
In-Reply-To: <453318@nixpkgs.nixlore.dev>
References: <453318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453318/commits/2d49a379b03a68512ccc18d0c801c7a0884819d8
X-GitHub-Login: rfeltis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 6 ++++++
 pkgs/by-name/fe/feishin/package.nix  | 1 +
 pkgs/by-name/r2/r2modman/package.nix | 1 +
 3 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1964f6b3e64f..48cad9457f4e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21888,6 +21888,12 @@
     githubId = 44014925;
     name = "Rexx Larsson";
   };
+  rfeltis = {
+    email = "rfeltis@gmail.com";
+    github = "rfeltis";
+    githubId = 2825162;
+    name = "Ralph Feltis";
+  };
   rgnns = {
     email = "jglievano@gmail.com";
     github = "rgnns";
diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index b831f522d769..17254e889d47 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -153,6 +153,7 @@ buildNpmPackage {
     maintainers = with lib.maintainers; [
       onny
       jlbribeiro
+      rfeltis
     ];
   };
 }
diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index 92adebab430e..6fbea6cfb903 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -119,6 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "r2modman";
     maintainers = with lib.maintainers; [
       huantian
+      rfeltis
     ];
     inherit (electron.meta) platforms;
   };
