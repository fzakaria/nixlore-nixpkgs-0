From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonschema-cli: 0.60.1 -> 0.60.2
Date: Sat, 07 Nov 2026 08:25:47 +0000
Message-ID: <584330.patch.e1a98cb5c16a@nixpkgs.nixlore.dev>
In-Reply-To: <584330@nixpkgs.nixlore.dev>
References: <584330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584330/commits/e1a98cb5c16ab5f62138dae6539795f0248bec88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index 02b349e2838d..c6f73b185b75 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsonschema-cli";
-  version = "0.60.1";
+  version = "0.60.2";
   __structuredAttrs = true;
 
   src = fetchCrate {
     pname = "jsonschema-cli";
     inherit (finalAttrs) version;
-    hash = "sha256-vEoShzy7njIE96JPPtn3P2gMqUOwcwbAYGbgK/clEKM=";
+    hash = "sha256-NtEZvHzqkYMDMrxlY/WSx+nxVUMXfb0diQQfH+q+hSs=";
   };
 
-  cargoHash = "sha256-gm91KHXJFAjlBTgFfbxMymBvu+SQpVa7azS3jaGHmaE=";
+  cargoHash = "sha256-kvg6P58UbGfn8urFhzO5UBB9TlvqS2/HJoaxOoTKzhU=";
 
   nativeBuildInputs = [
     pkg-config
