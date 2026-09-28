From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fittrackee: 1.3.5 -> 1.4.0b1
Date: Mon, 28 Sep 2026 02:56:28 +0000
Message-ID: <567730.patch.fd6ebcd97a31@nixpkgs.nixlore.dev>
In-Reply-To: <567730@nixpkgs.nixlore.dev>
References: <567730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567730/commits/fd6ebcd97a3110b78790a5d76dad6dd53ca8469a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index b955670010c1..ef03337b3819 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -11,14 +11,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fittrackee";
-  version = "1.3.5";
+  version = "1.4.0b1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "FitTrackee";
     repo = "FitTrackee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IJ/Y1y94esoJtGNJBUbwQo5H0s6hGcUDCIfI1RUht1c=";
+    hash = "sha256-RzABlTt1LKdRsmWxxI2kC6dj6Zn2q7LjIwEKZtL+lKM=";
   };
 
   makeCacheWritable = true;
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-zIqkJdXeQjvXW9TSKZ2Qs9YwiSdRb7HNhZB9Roauu9Y=";
+    hash = "sha256-KE3DS4TMSunHHYEkLROnFSJHiY0EZtL3jSJ0tZTmtmI=";
     sourceRoot = "${finalAttrs.src.name}/fittrackee_client";
   };
 
