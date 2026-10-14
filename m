From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nlohmann_json_schema_validator: 2.4.0 -> 2.4.1
Date: Wed, 14 Oct 2026 03:50:08 +0000
Message-ID: <573871.patch.77493c86afed@nixpkgs.nixlore.dev>
In-Reply-To: <573871@nixpkgs.nixlore.dev>
References: <573871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573871/commits/77493c86afedcef7d9654a5dd481088a73ab23b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
index c8f8b78d0240..c4316941ccda 100644
--- a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nlohmann_json_schema_validator";
-  version = "2.4.0";
+  version = "2.4.1";
 
   outputs = [
     "out"
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pboettch";
     repo = "json-schema-validator";
     rev = finalAttrs.version;
-    hash = "sha256-VTRnlkcSPMCRQiu5H2P44nHG1JMV9gl04xYjppstsk4=";
+    hash = "sha256-gA4KqlskJYNtrFRiVPaJEzo8Kk4rGqgN/MWACj+InP8=";
   };
 
   buildInputs = [ nlohmann_json ];
