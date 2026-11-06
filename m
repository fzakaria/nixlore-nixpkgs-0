From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-10-25 -> sdk-v0.0.5-unstable-2026-11-05
Date: Fri, 06 Nov 2026 01:13:02 +0000
Message-ID: <583837.patch.55a1e6bbe3af@nixpkgs.nixlore.dev>
In-Reply-To: <583837@nixpkgs.nixlore.dev>
References: <583837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583837/commits/55a1e6bbe3af9221fa1e1c94eb78f2b14e834d62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b487fb3551e1..1e3aa1fcb964 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-10-25";
+  version = "sdk-v0.0.5-unstable-2026-11-05";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "b7ea0f2912b64f9d486a382aa2923279283fc8c0";
-    hash = "sha256-feTlt/WmSKbG31jmyQH5Ci8fcnrQpIhxsc6iCISZwhU=";
+    rev = "981ecc0c7261f0e151c67bcc9a0d879fef097183";
+    hash = "sha256-nGdYnT+S61cnCfXgJcoxP223h8Q3pWznzzP+jBiqqIE=";
   };
 
   node_modules = node_modules finalAttrs;
