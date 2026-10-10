From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] esphome-device-builder.frontend: 0.1.329 -> 0.1.371
Date: Sat, 10 Oct 2026 10:36:47 +0000
Message-ID: <572446.patch.a26b6e139d31@nixpkgs.nixlore.dev>
In-Reply-To: <572446@nixpkgs.nixlore.dev>
References: <572446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572446/commits/a26b6e139d3108a9d385d49e2e46498643c7ce0a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/esphome/device-builder-frontend/compare/0.1.329...0.1.371
* changelog: https://github.com/esphome/device-builder-frontend/releases#release-0.1.371
* esphome@1.24.0 requires frontend@0.1.371 (https://github.com/esphome/device-builder/blob/1.24.0/pyproject.toml#L15)
---
 pkgs/by-name/es/esphome-device-builder/frontend.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index 4cb5b98d240d..8e9d1247bde4 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -14,7 +14,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "esphome-device-builder-frontend";
-  version = "0.1.329";
+  version = "0.1.371";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -23,14 +23,14 @@ buildPythonPackage (finalAttrs: {
     owner = "esphome";
     repo = "device-builder-frontend";
     tag = finalAttrs.version;
-    hash = "sha256-Zai2wwrexO9H+LCfEuckfRffuqyKOkG7p/42NeVGcsc=";
+    hash = "sha256-0aZzvlkv8x+MBMJsvJ2uztFJSaq29qgE16d0M3s7igU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-w18G+v511uGXJyhQxnVvBVKfRIfnxJmOP2BCd4mcveo=";
+    hash = "sha256-YuPZWBtDBoJ/Ha/A70zXsJoXUXh+IxIxMo6w1DT5fwQ=";
   };
 
   nativeBuildInputs = [
