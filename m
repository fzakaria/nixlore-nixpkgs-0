From: "Jan-Niklas Weghorn" <jan-niklas.weghorn@wemolo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: pin to NodeJS 24
Date: Tue, 31 Mar 2026 10:51:59 +0000
Message-ID: <505264.patch.95dcb3c8f3da@nixpkgs.nixlore.dev>
In-Reply-To: <505264@nixpkgs.nixlore.dev>
References: <505264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505264/commits/95dcb3c8f3da614d4bc007c1d64045927108b07f
X-GitHub-Login: jrester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index a46598d869c0..318ee8928b71 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_latest,
+  nodejs_24,
   versionCheckHook,
   node-gyp,
   python3,
@@ -13,10 +13,10 @@
 
 let
   buildNpmPackage' = buildNpmPackage.override {
-    nodejs = nodejs_latest;
+    nodejs = nodejs_24;
   };
   node-gyp' = node-gyp.override {
-    nodejs = nodejs_latest;
+    nodejs = nodejs_24;
   };
 in
 buildNpmPackage' rec {
