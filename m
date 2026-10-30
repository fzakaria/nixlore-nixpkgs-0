From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quint: 0.33.0 -> 0.33.1
Date: Fri, 30 Oct 2026 23:49:24 +0000
Message-ID: <581193.patch.11f818dce02b@nixpkgs.nixlore.dev>
In-Reply-To: <581193@nixpkgs.nixlore.dev>
References: <581193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581193/commits/11f818dce02bb57fa1e6f07db26f6ebf206719d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quint/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
index 5739c9251684..c3dbd92523c6 100644
--- a/pkgs/by-name/qu/quint/package.nix
+++ b/pkgs/by-name/qu/quint/package.nix
@@ -18,9 +18,9 @@
 }:
 
 let
-  version = "0.33.0";
-  apalacheVersion = "0.62.1";
-  evaluatorVersion = "0.7.0";
+  version = "0.33.1";
+  apalacheVersion = "0.62.4";
+  evaluatorVersion = "0.7.1";
 
   metaCommon = {
     description = "Formal specification language with TLA+ semantics";
@@ -34,7 +34,7 @@ let
     owner = "quint-co";
     repo = "quint";
     tag = "v${version}";
-    hash = "sha256-ywcK3GahcA/GWoKTAYr9lSU7k2r1OfA5OALp4f04Vxs=";
+    hash = "sha256-F0Yj9e+qTOlj6RzspvkEhilXC6pFHvISBRLgvJmon7I=";
   };
 
   # Build the Quint CLI from source
@@ -44,7 +44,7 @@ let
 
     sourceRoot = "${src.name}/quint";
 
-    npmDepsHash = "sha256-IsiIdfQQL0XvlB79EHCH9WNM7/5I8zg9CZKtO7L9hno=";
+    npmDepsHash = "sha256-Bk21CfCh1xsY1cIYnSQfxxcpVkRbBg5EfGbFvJlTcvE=";
 
     npmBuildScript = "compile";
 
@@ -90,7 +90,7 @@ let
   # Download Apalache. It runs on the JVM, so no need to build it from source.
   apalacheDist = fetchzip {
     url = "https://github.com/apalache-mc/apalache/releases/download/v${apalacheVersion}/apalache.tgz";
-    hash = "sha256-/BLs3nfUuYeGhBmiA/Fa0mzOyKibMHdnG9rU/6ZU6ZM=";
+    hash = "sha256-N5+OWsL+x37q8QsJRSeHlZk+Hfs9wQNixy2PZOea6Hg=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
