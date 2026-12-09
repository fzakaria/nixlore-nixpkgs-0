From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-11-29 -> sdk-v0.0.5-unstable-2026-12-09
Date: Wed, 09 Dec 2026 08:47:05 +0000
Message-ID: <599746.patch.c0374b7563cb@nixpkgs.nixlore.dev>
In-Reply-To: <599746@nixpkgs.nixlore.dev>
References: <599746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599746/commits/c0374b7563cbb899297205487d834df704d5ce33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 658e204a5dd1..f14c1bbf665b 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-11-29";
+  version = "sdk-v0.0.5-unstable-2026-12-09";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "93b1802ef1d74da53cb167b970319e0c87d6f5a4";
-    hash = "sha256-oSMNoaSsZkpJ/RUJf6+kD51mjV1PmwE7qKWFSzocasI=";
+    rev = "07f5eb44f95d468ba004f6250a4ae7e4e316a63c";
+    hash = "sha256-XTNJc6rTHAVl4NJQ+JgFwVKlDqZCkjQvUiF/oqOueqI=";
   };
 
   node_modules = node_modules finalAttrs;
