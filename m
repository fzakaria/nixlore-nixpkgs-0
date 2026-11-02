From: "Romain Gautier" <mail@romain.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frankenphp: 1.13.4 -> 1.13.5
Date: Mon, 02 Nov 2026 14:32:52 +0000
Message-ID: <582254.patch.2f2bce9b29d1@nixpkgs.nixlore.dev>
In-Reply-To: <582254@nixpkgs.nixlore.dev>
References: <582254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582254/commits/2f2bce9b29d1b3535c0c10a78978c9ef74479125
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.13.5

Fixes GHSA-j99q-3wr8-xj43
Fixes GHSA-jvmv-5538-pqpg
Fixes GHSA-2725-rh2w-9j9w
Fixes GHSA-j45x-h238-h4xx
Fixes GHSA-5359-vg53-5464
Fixes GHSA-q6vv-3p75-53wr
Fixes GHSA-2x4j-r638-wxff
Fixes GHSA-388m-835f-7723
Fixes GHSA-g7pw-whv8-97j7
Fixes GHSA-v7hf-4gqv-hf8p
Fixes GHSA-8qcf-v46r-g2mc
Fixes GHSA-j2f3-wxf2-8qgv
Fixes GHSA-xh92-4p94-ch7x
Fixes GHSA-hfxc-999w-mp67
Fixes GHSA-g9v4-rp77-rv76
Fixes GHSA-cp2q-fc46-38f5
Fixes GHSA-28vm-87fh-3px5

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 0f9bdcb13c420ddf9edff62924679ec234e9d627)
---
 pkgs/by-name/fr/frankenphp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 49ddab5e5150..0d7a8565c3da 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.13.4";
+  version = "1.13.5";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o5/WWa9T5WnjpJV+PGXZWHtkghbiYNQhRzy37YANEnU=";
+    hash = "sha256-QVDomvFyWS7/IvjRCP6OshuY4j78Awv8Anx7/LJS8Ok=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-JAQL48CEwyGsCkrZis8Mi8Ewzxt4SoMe3BzV/m5J4J4=";
+  vendorHash = "sha256-zqnBEKHw0VPvIoP1eX6uKlhDaVCyjicxQlr7uXcEyeQ=";
 
   buildInputs = [
     phpUnwrapped
