From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-10-25 -> sdk-v0.0.5-unstable-2026-11-18
Date: Wed, 18 Nov 2026 04:08:38 +0000
Message-ID: <589743.patch.210002e4ca1b@nixpkgs.nixlore.dev>
In-Reply-To: <589743@nixpkgs.nixlore.dev>
References: <589743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589743/commits/210002e4ca1b79c3ae4733fd763acd6f77b099dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b487fb3551e1..6fc7cc5de4ab 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-10-25";
+  version = "sdk-v0.0.5-unstable-2026-11-18";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "b7ea0f2912b64f9d486a382aa2923279283fc8c0";
-    hash = "sha256-feTlt/WmSKbG31jmyQH5Ci8fcnrQpIhxsc6iCISZwhU=";
+    rev = "a4343a78583b87e94f04c79775f809aa2d11dff9";
+    hash = "sha256-r6w30zHiz8MNLH1H5AjK2YRaORHfJx8FnFz6U13bD50=";
   };
 
   node_modules = node_modules finalAttrs;
