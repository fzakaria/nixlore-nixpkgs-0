From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: 1.5.0 -> 1.7.0
Date: Mon, 10 Nov 2025 22:37:00 +0000
Message-ID: <460492.patch.9b1831c44d6b@nixpkgs.nixlore.dev>
In-Reply-To: <460492@nixpkgs.nixlore.dev>
References: <460492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460492/commits/9b1831c44d6bf924fe0b64dc02cef29cd21f4412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix         |  6 +++---
 .../ho/homepage-dashboard/prerender_cache_path.patch   | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 495f99d32624..1ad8b0db102c 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "1.5.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pbfelNsLHViqw4ef50pSoKbZ70VH6idG+cmH0URNxko=";
+    hash = "sha256-03am9z381UozNsmWZefopMp8/tLycXJyiZ5BUGaV1kY=";
   };
 
   # This patch ensures that the cache implementation respects the env
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       ;
     fetcherVersion = 1;
-    hash = "sha256-pwh0GzziXgDJOYyUK+u6jXgD1uVUzf/Mpx2thaiXLKM=";
+    hash = "sha256-svkqmRFwZpcExFWtAbLL0lpHhzsI2s7RiLfQajIqjck=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
index 3c0da3425908..4601e59ec3f6 100644
--- a/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
+++ b/pkgs/by-name/ho/homepage-dashboard/prerender_cache_path.patch
@@ -1,8 +1,8 @@
 diff --git a/package.json b/package.json
-index 28b86649..16f71f77 100644
+index 927674f3..e7d45ae6 100644
 --- a/package.json
 +++ b/package.json
-@@ -74,6 +74,9 @@
+@@ -67,6 +67,9 @@
      "onlyBuiltDependencies": [
        "osx-temperature-sensor",
        "sharp"
@@ -33,7 +33,7 @@ index 00000000..39b17f16
 +         if (ctx.maxMemoryCacheSize) {
 +             if (!FileSystemCache.memoryCache) {
 diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 113bacff..5dde94f0 100644
+index 2765fe04..11dc6a81 100644
 --- a/pnpm-lock.yaml
 +++ b/pnpm-lock.yaml
 @@ -4,6 +4,11 @@ settings:
@@ -61,7 +61,7 @@ index 113bacff..5dde94f0 100644
        ping:
          specifier: ^0.4.4
          version: 0.4.4
-@@ -5162,7 +5167,7 @@ snapshots:
+@@ -5243,7 +5248,7 @@ snapshots:
  
    net@1.0.2: {}
  
@@ -70,7 +70,7 @@ index 113bacff..5dde94f0 100644
      dependencies:
        '@babel/runtime': 7.26.9
        '@types/hoist-non-react-statics': 3.3.6
-@@ -5170,14 +5175,14 @@ snapshots:
+@@ -5251,14 +5256,14 @@ snapshots:
        hoist-non-react-statics: 3.3.2
        i18next: 21.10.0
        i18next-fs-backend: 1.2.0
