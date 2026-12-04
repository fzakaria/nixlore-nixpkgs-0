From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipcalc: 1.2.0 -> 1.2.1
Date: Fri, 04 Dec 2026 13:08:47 +0000
Message-ID: <597495.patch.52787f7ec97b@nixpkgs.nixlore.dev>
In-Reply-To: <597495@nixpkgs.nixlore.dev>
References: <597495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597495/commits/52787f7ec97b29f5bc2275c53cfc750f4e08af3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipcalc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipcalc/package.nix b/pkgs/by-name/ip/ipcalc/package.nix
index ec62872b72e4..da0559c09c7e 100644
--- a/pkgs/by-name/ip/ipcalc/package.nix
+++ b/pkgs/by-name/ip/ipcalc/package.nix
@@ -11,10 +11,10 @@
   withGeo ? null,
 }:
 assert
-  withGeo == null || throw "withGeo is no longer supported as libGeoIP support was removed upstream"; # Added v1.2.0
+  withGeo == null || throw "withGeo is no longer supported as libGeoIP support was removed upstream"; # Added v1.2.1
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipcalc";
-  version = "1.2.0";
+  version = "1.2.1";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ipcalc";
     repo = "ipcalc";
     rev = finalAttrs.version;
-    hash = "sha256-MiXdqgW5yGQWY0bPYQzAfWB6KN5KjXCJCT5PB/+o3NM=";
+    hash = "sha256-PqrVfWgB1xsx/x6btkak+7rdb+r4bRydExn2n+qWOZU=";
   };
 
   postPatch = ''
