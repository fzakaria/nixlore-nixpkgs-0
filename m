From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] jsonschema-cli: 0.60.2 -> 0.61.2
Date: Thu, 19 Nov 2026 16:32:02 +0000
Message-ID: <590515.patch.5e086e15f08b@nixpkgs.nixlore.dev>
In-Reply-To: <590515@nixpkgs.nixlore.dev>
References: <590515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590515/commits/5e086e15f08ba11670eebde77a9d73ec37691096
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index c6f73b185b75..fb92a239fae2 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsonschema-cli";
-  version = "0.60.2";
+  version = "0.61.2";
   __structuredAttrs = true;
 
   src = fetchCrate {
     pname = "jsonschema-cli";
     inherit (finalAttrs) version;
-    hash = "sha256-NtEZvHzqkYMDMrxlY/WSx+nxVUMXfb0diQQfH+q+hSs=";
+    hash = "sha256-8TPV0CK68qJE0kuJlq2S9K/QISiN62IbV6TgvLXFt5g=";
   };
 
-  cargoHash = "sha256-kvg6P58UbGfn8urFhzO5UBB9TlvqS2/HJoaxOoTKzhU=";
+  cargoHash = "sha256-BC32sfqKrGO0du7k75gwO8AtN1UWTcpYlDKVAuPUe+I=";
 
   nativeBuildInputs = [
     pkg-config
