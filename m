From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lx-music-desktop: 2.12.6 -> 2.12.7
Date: Mon, 30 Nov 2026 09:07:55 +0000
Message-ID: <595475.patch.b1d9ee900cbb@nixpkgs.nixlore.dev>
In-Reply-To: <595475@nixpkgs.nixlore.dev>
References: <595475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595475/commits/b1d9ee900cbb56f4ab7b58e98df348a33b6182b6
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lx-music-desktop/electron-version.patch   | 28 +++++++++----------
 pkgs/by-name/lx/lx-music-desktop/package.nix  |  6 ++--
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/lx/lx-music-desktop/electron-version.patch b/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
index b30004dd7810..ef2661b00b33 100644
--- a/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
+++ b/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
@@ -4,32 +4,32 @@
      "css-loader": "^7.1.5",
      "css-minimizer-webpack-plugin": "^8.0.0",
      "del": "^6.1.1",
--    "electron": "42.11.6",
-+    "electron": "44.9.1",
-     "electron-builder": "^26.15.7",
+-    "electron": "^43.8.13",
++    "electron": "44.11.4",
+     "electron-builder": "^26.18.0",
      "electron-debug": "^3.2.0",
      "electron-devtools-installer": "github:lyswhut/electron-devtools-installer#64596d615c1fc891eefd8aef1dfcb2c87aaadf03",
 --- a/package-lock.json
 +++ b/package-lock.json
-@@ -50,7 +50,7 @@
+@@ -49,7 +49,7 @@
          "css-loader": "^7.1.5",
          "css-minimizer-webpack-plugin": "^8.0.0",
          "del": "^6.1.1",
--        "electron": "42.11.6",
-+        "electron": "44.9.1",
-         "electron-builder": "^26.15.7",
+-        "electron": "^43.8.13",
++        "electron": "44.11.4",
+         "electron-builder": "^26.18.0",
          "electron-debug": "^3.2.0",
          "electron-devtools-installer": "github:lyswhut/electron-devtools-installer#64596d615c1fc891eefd8aef1dfcb2c87aaadf03",
-@@ -5396,9 +5396,9 @@
+@@ -5168,9 +5168,9 @@
        }
      },
      "node_modules/electron": {
--      "version": "42.11.6",
--      "resolved": "https://registry.npmjs.org/electron/-/electron-42.11.6.tgz",
--      "integrity": "sha512-IgDsjQp+CYLnArfQbzzS2VmkRgHmSU1G9nGVOtSnFpkUYR8rkeAUSDO77qtqAPX1jgAGly1kgisUmwB9CbUHXw==",
-+      "version": "44.9.1",
-+      "resolved": "https://registry.npmjs.org/electron/-/electron-44.9.1.tgz",
-+      "integrity": "sha512-x/tECFFDa2OFNjMObFH0EGKWrCnFZPOR1wP2iMIVt0STecGl8FmDXdaiaryY0kf8mtw9kSLP2yK8dfdaWkfDmw==",
+-      "version": "43.8.13",
+-      "resolved": "https://registry.npmjs.org/electron/-/electron-43.8.13.tgz",
+-      "integrity": "sha512-IvtRDVsbEAOJtXw0TtGqVoHQ/2DVpEmgtQL0iJvERdm4TcwbaXVbuhpXifvaPDO+9ZdJO3NMS2OsZ7bzP5d+kQ==",
++      "version": "44.11.4",
++      "resolved": "https://registry.npmjs.org/electron/-/electron-44.11.4.tgz",
++      "integrity": "sha512-AJRr0b0F+Kt+iqmdFGLNUhluVHhcNUfFCm6AFXY/l9TmUr+fE6hW4HWVaaJGdhKkZiiVJ7ZgbAo2vQqWJ1C4jQ==",
        "dev": true,
        "license": "MIT",
        "dependencies": {
diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 227b632489ee..ee950123328f 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "lx-music-desktop";
-  version = "2.12.6";
+  version = "2.12.7";
 
   src = fetchFromGitHub {
     owner = "lyswhut";
     repo = "lx-music-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CrQ6kdOY/NqJv8AQ7MuHDUHzY37cRb2bWSVruxjVdJk=";
+    hash = "sha256-k2isrFYqzL5drvZAvaffOZxjRfNommBscu+yGUrxHvU=";
   };
 
   desktopItems = [
@@ -67,7 +67,7 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-LF/E7JJZQQzEHTEQeFiYa1eMeV+OrqK+8ktwhTmRY30=";
+  npmDepsHash = "sha256-PVCQmxIbJFYjl851cdULoF3w8Xn0ScfIZEA8feWxirs=";
 
   makeCacheWritable = true;
 
