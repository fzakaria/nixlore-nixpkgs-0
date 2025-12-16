From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nlohmann_json_schema_validator: 2.3.0 -> 2.4.0
Date: Tue, 16 Dec 2025 19:36:59 +0000
Message-ID: <471441.patch.e5d8625afb16@nixpkgs.nixlore.dev>
In-Reply-To: <471441@nixpkgs.nixlore.dev>
References: <471441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471441/commits/e5d8625afb163b30120ef669e42d09120b56c777
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
index 23498cb57ad8..f6f36f8b0497 100644
--- a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nlohmann_json_schema_validator";
-  version = "2.3.0";
+  version = "2.4.0";
 
   outputs = [
     "out"
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pboettch";
     repo = "json-schema-validator";
     rev = finalAttrs.version;
-    hash = "sha256-Ybr5dNmjBBPTYPvgorJ6t2+zvAjxYQISWXJmgUVHBVE=";
+    hash = "sha256-VTRnlkcSPMCRQiu5H2P44nHG1JMV9gl04xYjppstsk4=";
   };
 
   buildInputs = [ nlohmann_json ];
