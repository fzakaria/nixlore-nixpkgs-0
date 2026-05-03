From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repath-studio: 0.4.13 -> 0.4.14
Date: Sun, 03 May 2026 03:44:57 +0000
Message-ID: <516029.patch.864101c53604@nixpkgs.nixlore.dev>
In-Reply-To: <516029@nixpkgs.nixlore.dev>
References: <516029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516029/commits/864101c53604e9ec787fa494d0e9c15774061e0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repath-studio/hardcode-git-paths.patch | 2 +-
 pkgs/by-name/re/repath-studio/package.nix              | 8 ++++----
 pkgs/by-name/re/repath-studio/pin-clojure.patch        | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/hardcode-git-paths.patch b/pkgs/by-name/re/repath-studio/hardcode-git-paths.patch
index f4cdff945c95..9e486ed36f2b 100644
--- a/pkgs/by-name/re/repath-studio/hardcode-git-paths.patch
+++ b/pkgs/by-name/re/repath-studio/hardcode-git-paths.patch
@@ -1,5 +1,5 @@
 diff --git a/deps.edn b/deps.edn
-index f33f54f..5e448d3 100644
+index 158801e..9456964 100644
 --- a/deps.edn
 +++ b/deps.edn
 @@ -1,8 +1,7 @@
diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index a9e19ab77b1d..f4560fed21e6 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -22,13 +22,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.13";
+  version = "0.4.14";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YqBbhx5WDAElfNpPpSf1qXddK3kZhqGnHhXu/qVl1BA=";
+    hash = "sha256-El3gXpfNofHev84tpa0v16y2Sjdo6kmlm44hgHcinCk=";
   };
 
   patches = [
@@ -47,7 +47,7 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-uTcHerTZwzeTFhjNs5ExgJU6u2fjDT5YlZemo3qNQOg=";
+  npmDepsHash = "sha256-gOk/hHWGLwAxPIBqasoUzfszPv911afb/VLn7w7g5KE=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithCache
@@ -181,7 +181,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-rh9dcgk4qZkBDguUGFCE6ZcPnqBG/v4jlT8py1PUHYM=";
+      outputHash = "sha256-fwKeKfOIAWj9HQdXpEafZuJz5jwXNKpkS0JmuP3FXo0=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
diff --git a/pkgs/by-name/re/repath-studio/pin-clojure.patch b/pkgs/by-name/re/repath-studio/pin-clojure.patch
index 9bda0cc4326b..a49fccbf0bf9 100644
--- a/pkgs/by-name/re/repath-studio/pin-clojure.patch
+++ b/pkgs/by-name/re/repath-studio/pin-clojure.patch
@@ -1,5 +1,5 @@
 diff --git a/deps.edn b/deps.edn
-index f33f54f..66fbfc4 100644
+index 158801e..91ea375 100644
 --- a/deps.edn
 +++ b/deps.edn
 @@ -1,5 +1,6 @@
