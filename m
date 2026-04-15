From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repath-studio: 0.4.12 -> 0.4.13
Date: Wed, 15 Apr 2026 21:45:18 +0000
Message-ID: <510428.patch.5210e4f57dcb@nixpkgs.nixlore.dev>
In-Reply-To: <510428@nixpkgs.nixlore.dev>
References: <510428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510428/commits/5210e4f57dcb83ff5696770b9509a708ddbcac40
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
index 1a3f099c7007..f4cdff945c95 100644
--- a/pkgs/by-name/re/repath-studio/hardcode-git-paths.patch
+++ b/pkgs/by-name/re/repath-studio/hardcode-git-paths.patch
@@ -1,5 +1,5 @@
 diff --git a/deps.edn b/deps.edn
-index 195de4e..6ebe31b 100644
+index f33f54f..5e448d3 100644
 --- a/deps.edn
 +++ b/deps.edn
 @@ -1,8 +1,7 @@
diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 2fe1a2dcfdd3..e0ad43c16654 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -22,13 +22,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.12";
+  version = "0.4.13";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sdM3owUYI0P12+R4YyYtF/20Zl0EpJY6t4Z1q/K5EqM=";
+    hash = "sha256-YqBbhx5WDAElfNpPpSf1qXddK3kZhqGnHhXu/qVl1BA=";
   };
 
   patches = [
@@ -47,7 +47,7 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-Zihy5VYlkeQtmZUS25kgu3aYGPfQdUxjNSK33WHOEeQ=";
+  npmDepsHash = "sha256-uTcHerTZwzeTFhjNs5ExgJU6u2fjDT5YlZemo3qNQOg=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithCache
@@ -181,7 +181,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-ytS7JiQUC7U0vxuQddxQfDnm0Pt4stkRBfiIlbOpeTk=";
+      outputHash = "sha256-rh9dcgk4qZkBDguUGFCE6ZcPnqBG/v4jlT8py1PUHYM=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
diff --git a/pkgs/by-name/re/repath-studio/pin-clojure.patch b/pkgs/by-name/re/repath-studio/pin-clojure.patch
index 48bd3d161bd7..9bda0cc4326b 100644
--- a/pkgs/by-name/re/repath-studio/pin-clojure.patch
+++ b/pkgs/by-name/re/repath-studio/pin-clojure.patch
@@ -1,5 +1,5 @@
 diff --git a/deps.edn b/deps.edn
-index 195de4e..02098e5 100644
+index f33f54f..66fbfc4 100644
 --- a/deps.edn
 +++ b/deps.edn
 @@ -1,5 +1,6 @@
