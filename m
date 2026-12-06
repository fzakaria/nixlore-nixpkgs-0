From: "manu" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bifrost: 2.3.2 -> 2.8.0
Date: Sun, 06 Dec 2026 23:38:32 +0000
Message-ID: <598505.patch.f362dfc73584@nixpkgs.nixlore.dev>
In-Reply-To: <598505@nixpkgs.nixlore.dev>
References: <598505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598505/commits/f362dfc7358428c7e1bf2046e62ab96e398fe0b5
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/maximhq/bifrost/releases/tag/transports/v2.8.0
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bi/bifrost/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index e088c990019e..b35f7663bf37 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -10,13 +10,13 @@
 }:
 
 let
-  version = "2.3.2";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "maximhq";
     repo = "bifrost";
     tag = "transports/v${version}";
-    hash = "sha256-qkAn7D/fZkCumpwjD11gSF5MSUKZqQ2/HojYxJJJcCg=";
+    hash = "sha256-Gse5xgnkLjdq6Vsrl3bkEOmRDS3ud9JpqVRnkk+NDDU=";
   };
 
   ui = buildNpmPackage {
@@ -24,7 +24,7 @@ let
     inherit version src;
     sourceRoot = "${src.name}/ui";
 
-    npmDepsHash = "sha256-sH7vaaCBRLSwDUNj/C1mwQtaQ+1Ft8AJkILHnugkceQ=";
+    npmDepsHash = "sha256-JtaSXBfz7toZ8gF9Jjq5iveV/b5obQNhA9VvjyvDky0=";
 
     # The default `build` script also copies its output into the Go tree, which
     # lies outside this source root; `build-enterprise` only runs the build.
@@ -46,7 +46,7 @@ buildGo127Module (finalAttrs: {
 
   modRoot = "transports";
   subPackages = [ "bifrost-http" ];
-  vendorHash = "sha256-0Pp/BY4OSUf7TVcjxsFOF9eq2kOg7oX07tVx2okplEA=";
+  vendorHash = "sha256-g5gaow/qIONa9/KL9g2kWB1D0jso/hlF5uC2/YEkNAw=";
 
   doCheck = false;
 
