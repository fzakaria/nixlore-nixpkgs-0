From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-10-25 -> sdk-v0.0.5-unstable-2026-11-29
Date: Sun, 29 Nov 2026 14:13:11 +0000
Message-ID: <595050.patch.557d58f4efe5@nixpkgs.nixlore.dev>
In-Reply-To: <595050@nixpkgs.nixlore.dev>
References: <595050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595050/commits/557d58f4efe5b537dcb7da447b0ce545478d4af9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b487fb3551e1..658e204a5dd1 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-10-25";
+  version = "sdk-v0.0.5-unstable-2026-11-29";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "b7ea0f2912b64f9d486a382aa2923279283fc8c0";
-    hash = "sha256-feTlt/WmSKbG31jmyQH5Ci8fcnrQpIhxsc6iCISZwhU=";
+    rev = "93b1802ef1d74da53cb167b970319e0c87d6f5a4";
+    hash = "sha256-oSMNoaSsZkpJ/RUJf6+kD51mjV1PmwE7qKWFSzocasI=";
   };
 
   node_modules = node_modules finalAttrs;
