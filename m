From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repath-studio: 0.4.14 -> 0.4.15
Date: Sun, 07 Jun 2026 03:49:58 +0000
Message-ID: <529013.patch.3be819cb2244@nixpkgs.nixlore.dev>
In-Reply-To: <529013@nixpkgs.nixlore.dev>
References: <529013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529013/commits/3be819cb2244ed39b4db446b386ea79a3c29a07c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16fbaedc1bb2fe457b981d7ea4cc0347fe4870c2)
---
 pkgs/by-name/re/repath-studio/package.nix       | 8 ++++----
 pkgs/by-name/re/repath-studio/pin-clojure.patch | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 6b4c09217ba5..202b6f94480f 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -21,13 +21,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.14";
+  version = "0.4.15";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-El3gXpfNofHev84tpa0v16y2Sjdo6kmlm44hgHcinCk=";
+    hash = "sha256-Fnu7tZ8chvnDMuMw4QD1NuQgaFOBzHfzl2ePQ5iwnao=";
   };
 
   patches = [
@@ -38,7 +38,7 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-gOk/hHWGLwAxPIBqasoUzfszPv911afb/VLn7w7g5KE=";
+  npmDepsHash = "sha256-0dSFEZ02D83yplqT3GV9TyUwJ3lDjxM47pGYwUXzatw=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithHome
@@ -188,7 +188,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-wpE6MAWXxrDq3Y8a+rr9PhBz9Qnj23HB+a+eselUf4Y=";
+      outputHash = "sha256-2ijBbKXKiXStWAyeLoRv8OSMoCfB2xA1TVw6xtlBPes=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
diff --git a/pkgs/by-name/re/repath-studio/pin-clojure.patch b/pkgs/by-name/re/repath-studio/pin-clojure.patch
index a49fccbf0bf9..38e3f57a074b 100644
--- a/pkgs/by-name/re/repath-studio/pin-clojure.patch
+++ b/pkgs/by-name/re/repath-studio/pin-clojure.patch
@@ -1,11 +1,11 @@
 diff --git a/deps.edn b/deps.edn
-index 158801e..91ea375 100644
+index 027cf5e..648c635 100644
 --- a/deps.edn
 +++ b/deps.edn
 @@ -1,5 +1,6 @@
  {:paths ["src"]
 - :deps {binaryage/devtools {:mvn/version "1.0.7"}
-+ :deps {org.clojure/clojure {:mvn/version "1.12.4"}
++ :deps {org.clojure/clojure {:mvn/version "1.12.5"}
 +        binaryage/devtools {:mvn/version "1.0.7"}
          camel-snake-kebab/camel-snake-kebab {:mvn/version "0.4.3"}
          clj-kdtree/clj-kdtree {:git/url "https://github.com/abscondment/clj-kdtree.git"
