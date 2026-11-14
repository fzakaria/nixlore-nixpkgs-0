From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirius: 0.9.0 -> 0.10.0
Date: Sat, 14 Nov 2026 13:15:24 +0000
Message-ID: <588168.patch.10eca21a7763@nixpkgs.nixlore.dev>
In-Reply-To: <588168@nixpkgs.nixlore.dev>
References: <588168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588168/commits/10eca21a7763ab80e2789ef93be3adc02086abaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nirius/package.nix b/pkgs/by-name/ni/nirius/package.nix
index 2a1696bb3e6f..9e8f0b80a9e2 100644
--- a/pkgs/by-name/ni/nirius/package.nix
+++ b/pkgs/by-name/ni/nirius/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nirius";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromSourcehut {
     owner = "~tsdh";
     repo = "nirius";
     rev = "nirius-${finalAttrs.version}";
-    hash = "sha256-GWbmX+x4X0VXb9kgpu1rS30hWK5MAuvGBp48MQfnS8w=";
+    hash = "sha256-ngsLkbCuHF+zSupU1b1EHXW+uwyN2QpqWGWBY6qar2w=";
   };
 
-  cargoHash = "sha256-RDDbx/JiyWwPOBEJDl7uJ1rGvGK1IYnjv0UTNjg+Yhc=";
+  cargoHash = "sha256-5UvJ5g4p0sUicLxEnC+h9ednHqwdlSSuTfDjgmeNSd0=";
 
   meta = {
     description = "Utility commands for the niri wayland compositor";
