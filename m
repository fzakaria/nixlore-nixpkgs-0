From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etlegacy-unwrapped: 2.86.0 -> 2.86.1
Date: Wed, 07 Oct 2026 19:45:41 +0000
Message-ID: <571472.patch.4cd492e88357@nixpkgs.nixlore.dev>
In-Reply-To: <571472@nixpkgs.nixlore.dev>
References: <571472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571472/commits/4cd492e883570581e04d6346f223c9715c7e6ce6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-assets/package.nix    | 2 +-
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 4 ++--
 pkgs/by-name/et/etlegacy/package.nix           | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-assets/package.nix b/pkgs/by-name/et/etlegacy-assets/package.nix
index 8fa8f074cbfd..0b9ad1dec48e 100644
--- a/pkgs/by-name/et/etlegacy-assets/package.nix
+++ b/pkgs/by-name/et/etlegacy-assets/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "etlegacy-assets";
-  version = "2.86.0";
+  version = "2.86.1";
 
   srcs =
     let
diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index 32815dc7c458..f0c65ebc42fb 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -22,7 +22,7 @@
   versionCheckHook,
 }:
 let
-  version = "2.86.0";
+  version = "2.86.1";
   fakeGit = writeScriptBin "git" ''
     if [ "$1" = "describe" ]; then
       echo "${version}"
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     owner = "etlegacy";
     repo = "etlegacy";
     tag = "v${version}";
-    hash = "sha256-3m6LJtZ0AbTYPXVnX80wdW7Wchd4mp5v5QAWKPjwctA=";
+    hash = "sha256-5jFThKkyaUl8+1Z5sUZ6MdEpfyWQ5hLzjl5SDnjeyB4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index eb425258a4e7..1098a73a9995 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -20,7 +20,7 @@ let
 in
 symlinkJoin {
   pname = "etlegacy";
-  version = "2.86.0";
+  version = "2.86.1";
 
   paths = [
     etlegacy-assets
