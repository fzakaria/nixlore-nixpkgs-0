From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lx-music-desktop: 2.12.1 -> 2.12.2
Date: Fri, 01 May 2026 12:05:10 +0000
Message-ID: <515399.patch.520b47aa268b@nixpkgs.nixlore.dev>
In-Reply-To: <515399@nixpkgs.nixlore.dev>
References: <515399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515399/commits/520b47aa268b5aa42f31e9fcfcc3baf98a93a746
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lx-music-desktop/electron-version.patch   | 73 -------------------
 pkgs/by-name/lx/lx-music-desktop/package.nix  |  7 +-
 2 files changed, 3 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/lx/lx-music-desktop/electron-version.patch

diff --git a/pkgs/by-name/lx/lx-music-desktop/electron-version.patch b/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
deleted file mode 100644
index b856591cae1f..000000000000
--- a/pkgs/by-name/lx/lx-music-desktop/electron-version.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-diff --git a/package-lock.json b/package-lock.json
-index 2d9324c..d3324fc 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -60,7 +60,7 @@
-         "css-loader": "^7.1.3",
-         "css-minimizer-webpack-plugin": "^7.0.4",
-         "del": "^6.1.1",
--        "electron": "37.6.1",
-+        "electron": "40.0.0",
-         "electron-builder": "^26.8.0",
-         "electron-debug": "^3.2.0",
-         "electron-devtools-installer": "github:lyswhut/electron-devtools-installer#64596d615c1fc891eefd8aef1dfcb2c87aaadf03",
-@@ -7539,15 +7539,15 @@
-       }
-     },
-     "node_modules/electron": {
--      "version": "37.6.1",
--      "resolved": "https://registry.npmjs.org/electron/-/electron-37.6.1.tgz",
--      "integrity": "sha512-aHtJVNjqf0lk7dlPoc1X+fMBpZtLn+XGvP6IYc3gooTwsD1D/Ic2SBRC9SnIk6LkWTsDaSF9jgH1d9Q7eABy/Q==",
-+      "version": "40.0.0",
-+      "resolved": "https://registry.npmjs.org/electron/-/electron-40.0.0.tgz",
-+      "integrity": "sha512-UyBy5yJ0/wm4gNugCtNPjvddjAknMTuXR2aCHioXicH7aKRKGDBPp4xqTEi/doVcB3R+MN3wfU9o8d/9pwgK2A==",
-       "dev": true,
-       "hasInstallScript": true,
-       "license": "MIT",
-       "dependencies": {
-         "@electron/get": "^2.0.0",
--        "@types/node": "^22.7.7",
-+        "@types/node": "^24.9.0",
-         "extract-zip": "^2.0.1"
-       },
-       "bin": {
-@@ -7868,15 +7868,22 @@
-       }
-     },
-     "node_modules/electron/node_modules/@types/node": {
--      "version": "22.19.11",
--      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.19.11.tgz",
--      "integrity": "sha512-BH7YwL6rA93ReqeQS1c4bsPpcfOmJasG+Fkr6Y59q83f9M1WcBRHR2vM+P9eOisYRcN3ujQoiZY8uk5W+1WL8w==",
-+      "version": "24.10.13",
-+      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.10.13.tgz",
-+      "integrity": "sha512-oH72nZRfDv9lADUBSo104Aq7gPHpQZc4BTx38r9xf9pg5LfP6EzSyH2n7qFmmxRQXh7YlUXODcYsg6PuTDSxGg==",
-       "dev": true,
-       "license": "MIT",
-       "dependencies": {
--        "undici-types": "~6.21.0"
-+        "undici-types": "~7.16.0"
-       }
-     },
-+    "node_modules/electron/node_modules/undici-types": {
-+      "version": "7.16.0",
-+      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.16.0.tgz",
-+      "integrity": "sha512-Zz+aZWSj8LE6zoxD+xrjh4VfkIG8Ya6LvYkZqtUQGJPZjYl53ypCaUwWqo7eI0x66KBGeRo+mlBEkMSeSZ38Nw==",
-+      "dev": true,
-+      "license": "MIT"
-+    },
-     "node_modules/emoji-regex": {
-       "version": "8.0.0",
-       "resolved": "https://registry.npmjs.org/emoji-regex/-/emoji-regex-8.0.0.tgz",
-diff --git a/package.json b/package.json
-index 4a17ca0..6e03adf 100644
---- a/package.json
-+++ b/package.json
-@@ -133,7 +133,7 @@
-     "css-loader": "^7.1.3",
-     "css-minimizer-webpack-plugin": "^7.0.4",
-     "del": "^6.1.1",
--    "electron": "37.6.1",
-+    "electron": "40.0.0",
-     "electron-builder": "^26.8.0",
-     "electron-debug": "^3.2.0",
-     "electron-devtools-installer": "github:lyswhut/electron-devtools-installer#64596d615c1fc891eefd8aef1dfcb2c87aaadf03",
diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index d8050c6c8f8f..25f38a9097e6 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -20,13 +20,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "lx-music-desktop";
-  version = "2.12.1";
+  version = "2.12.2";
 
   src = fetchFromGitHub {
     owner = "lyswhut";
     repo = "lx-music-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bhgXNk1WUVYb5/42uLIi+V8Ivc9/ykul+Um6QmGlvyk=";
+    hash = "sha256-0hUm7BfjI4x22DsAPX/VZo+IKInSl6hhylTK0awPhYo=";
   };
 
   desktopItems = [
@@ -57,7 +57,6 @@ buildNpmPackage (finalAttrs: {
     (replaceVars ./electron-builder.patch {
       electron_version = electron.version;
     })
-    ./electron-version.patch
   ];
 
   nativeBuildInputs = [
@@ -68,7 +67,7 @@ buildNpmPackage (finalAttrs: {
   # Npm 11 (nodejs 24) can't resolve all dependencies from the prefetched cache.
   nodejs = nodejs_22;
 
-  npmDepsHash = "sha256-62ytK6WNwdkKfci2gsC+WVDcNi247IXqFGBWa5a5J5c=";
+  npmDepsHash = "sha256-iIymnYIAE8rFEa8I2nVt2JrMyRiZL5nBS+HfNoDN1Hk=";
 
   makeCacheWritable = true;
 
