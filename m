From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-pairs: 1.5.2 -> 1.5.6
Date: Thu, 13 Aug 2026 01:43:09 +0000
Message-ID: <552089.patch.23ba4e5174c4@nixpkgs.nixlore.dev>
In-Reply-To: <552089@nixpkgs.nixlore.dev>
References: <552089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552089/commits/23ba4e5174c450fdb438f83efdb4637f78df81d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/coc-pairs/package-lock-fix.patch       | 28 -------------------
 pkgs/by-name/co/coc-pairs/package.nix         |  6 ++--
 2 files changed, 3 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/co/coc-pairs/package-lock-fix.patch b/pkgs/by-name/co/coc-pairs/package-lock-fix.patch
index 05f1a8c9970a..e69de29bb2d1 100644
--- a/pkgs/by-name/co/coc-pairs/package-lock-fix.patch
+++ b/pkgs/by-name/co/coc-pairs/package-lock-fix.patch
@@ -1,28 +0,0 @@
-diff --git c/package-lock.json i/package-lock.json
-index ee9b22f..4d693ab 100644
---- c/package-lock.json
-+++ i/package-lock.json
-@@ -1,12 +1,12 @@
- {
-   "name": "coc-pairs",
--  "version": "1.5.1",
-+  "version": "1.5.2",
-   "lockfileVersion": 3,
-   "requires": true,
-   "packages": {
-     "": {
-       "name": "coc-pairs",
--      "version": "1.5.1",
-+      "version": "1.5.2",
-       "license": "MIT",
-       "devDependencies": {
-         "@chemzqm/tsconfig": "^0.0.3",
-@@ -20,6 +20,8 @@
-     },
-     "node_modules/@chemzqm/tsconfig": {
-       "version": "0.0.3",
-+      "resolved": "https://registry.npmjs.org/@chemzqm/tsconfig/-/tsconfig-0.0.3.tgz",
-+      "integrity": "sha512-MjF25vbqLYR+S+JJLgBi0vn4gZqv/C87H+yPSlVKEqlIJAJOGJOgFPUFvRS7pdRHqkv2flX/oRxzxhlu2V0X1w==",
-       "dev": true,
-       "license": "MIT"
-     },
diff --git a/pkgs/by-name/co/coc-pairs/package.nix b/pkgs/by-name/co/coc-pairs/package.nix
index b3ea649b751e..dc0c6677accb 100644
--- a/pkgs/by-name/co/coc-pairs/package.nix
+++ b/pkgs/by-name/co/coc-pairs/package.nix
@@ -6,20 +6,20 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-pairs";
-  version = "1.5.2";
+  version = "1.5.6";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-pairs";
     tag = finalAttrs.version;
-    hash = "sha256-CUNnNS8mRjyVyjFw4dLnFpskdZNn/+UjVwOcuZJkeNw=";
+    hash = "sha256-trHjKXkzbYwihDnuxLILZapFnhpbntclW7NgdV+Ok8M=";
   };
 
   patches = [
     ./package-lock-fix.patch
   ];
 
-  npmDepsHash = "sha256-yIMed7x5EzJMMhsA/O08kLpVYMujyJq1qol/KilxxTs=";
+  npmDepsHash = "sha256-h4FecfEDjj5lwPyGz4LWGGHLpPu4EvxcjU69Zd7uvTs=";
 
   passthru.updateScript = ./update.sh;
 
