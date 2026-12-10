From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-utils: 1.12.0 -> 1.12.1
Date: Thu, 10 Dec 2026 22:44:37 +0000
Message-ID: <600535.patch.3ed705ac3c24@nixpkgs.nixlore.dev>
In-Reply-To: <600535@nixpkgs.nixlore.dev>
References: <600535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600535/commits/3ed705ac3c24beae4a4cf90de9effce1209904a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlr-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-utils/package.nix b/pkgs/by-name/wl/wlr-utils/package.nix
index be3585657b3c..39cad28ada6c 100644
--- a/pkgs/by-name/wl/wlr-utils/package.nix
+++ b/pkgs/by-name/wl/wlr-utils/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wlr-utils";
-  version = "1.12.0";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "sjourdois";
     repo = "wlr-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J2PoWq6FHbiyk9c826V67T7bn5h4dYmN8wQGC/t1GiM=";
+    hash = "sha256-PdHaeG3rTSfWbCIBw13KtQ7xRH2gY23G7UK8xe3oJ3c=";
   };
 
-  cargoHash = "sha256-LZ5tIZa4EcPqLwXHOmR/iyCVUsnd/u/SDIYIn8CAles=";
+  cargoHash = "sha256-EHVwWusFsNZMShtI9nZIwolUsQjcbFue3lngPWcNr6k=";
 
   nativeBuildInputs = [
     pkg-config
