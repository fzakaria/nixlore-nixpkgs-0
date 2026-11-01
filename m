From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin-3k: 3000.20.0 -> 3000.21.0
Date: Sun, 01 Nov 2026 14:51:00 +0000
Message-ID: <581791.patch.d4d36202e2db@nixpkgs.nixlore.dev>
In-Reply-To: <581791@nixpkgs.nixlore.dev>
References: <581791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581791/commits/d4d36202e2dbe8cada8e1d59c751fddc2bb55e8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olivetin/3k.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin/3k.nix b/pkgs/by-name/ol/olivetin/3k.nix
index 0daee82bb029..93a00bdcef93 100644
--- a/pkgs/by-name/ol/olivetin/3k.nix
+++ b/pkgs/by-name/ol/olivetin/3k.nix
@@ -16,18 +16,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "olivetin";
-  version = "3000.20.0";
+  version = "3000.21.0";
 
   src = fetchFromGitHub {
     owner = "OliveTin";
     repo = "OliveTin";
     tag = finalAttrs.version;
-    hash = "sha256-nZ8ougqnMWz1ZStaUdstz0qWqqaoNDOetTgWlAsBMNw=";
+    hash = "sha256-oIAmOIWakkT3b/4HRQEtqPQyyNWDa8FQNLId6jZHv+0=";
   };
 
   modRoot = "service";
 
-  vendorHash = "sha256-vJuektBJSYcOYXD+s9bX41ML1f+n+aYM3qwSFfe183w=";
+  vendorHash = "sha256-cEa/UFsS7qYb2zfgnmq8xLnSHgDIpjmIdkIjNCyUOdA=";
 
   subPackages = [ "." ];
 
@@ -82,7 +82,7 @@ buildGoModule (finalAttrs: {
     pname = "olivetin-webui";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-a+n6rXj09plIYZ9dyirSyioxWk2D0rDRoSZq8FivwhA=";
+    npmDepsHash = "sha256-yL30aa5Ykzmc1WwemWDGSEmqR3IGrO1oGoTHjE2dM20=";
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
 
