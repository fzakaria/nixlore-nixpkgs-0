From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonschema-cli: 0.61.2 -> 0.63.2
Date: Mon, 30 Nov 2026 15:53:53 +0000
Message-ID: <595631.patch.cba3c8bf9e1c@nixpkgs.nixlore.dev>
In-Reply-To: <595631@nixpkgs.nixlore.dev>
References: <595631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595631/commits/cba3c8bf9e1c419dcc630e80a746131489e4ee8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index fb92a239fae2..9cfa831a417e 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsonschema-cli";
-  version = "0.61.2";
+  version = "0.63.2";
   __structuredAttrs = true;
 
   src = fetchCrate {
     pname = "jsonschema-cli";
     inherit (finalAttrs) version;
-    hash = "sha256-8TPV0CK68qJE0kuJlq2S9K/QISiN62IbV6TgvLXFt5g=";
+    hash = "sha256-lOccdyNWh6tg3HFpXwDwchIyVlsZhyaIkIdCRBmD0ew=";
   };
 
-  cargoHash = "sha256-BC32sfqKrGO0du7k75gwO8AtN1UWTcpYlDKVAuPUe+I=";
+  cargoHash = "sha256-gbqcLCTQembkkIIkYPtOz0x9uDTKszTPOVGdPOJquCw=";
 
   nativeBuildInputs = [
     pkg-config
