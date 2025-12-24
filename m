From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixd: 2.7.0 -> 2.8.0
Date: Wed, 24 Dec 2025 03:31:16 +0000
Message-ID: <473757.patch.92580347c8fd@nixpkgs.nixlore.dev>
In-Reply-To: <473757@nixpkgs.nixlore.dev>
References: <473757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473757/commits/92580347c8fd38622c65efd7478a0fb693a4e306
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nix-community/nixd/releases/tag/2.8.0
---
 pkgs/development/tools/language-servers/nixd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 0fba91572fc5..389b89855ce3 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -22,13 +22,13 @@
 let
   nixComponents = nixVersions.nixComponents_2_30;
   common = rec {
-    version = "2.7.0";
+    version = "2.8.0";
 
     src = fetchFromGitHub {
       owner = "nix-community";
       repo = "nixd";
       tag = version;
-      hash = "sha256-VPUX/68ysFUr1S8JW9I1rU5UcRoyZiCjL+9u2owrs6w=";
+      hash = "sha256-7B6jRkgqX5UCFXd0Bz7JFNG9ce3xeRNwXZyPR4nm4h0=";
     };
 
     nativeBuildInputs = [
@@ -73,6 +73,7 @@ in
       ];
 
       buildInputs = [
+        nixComponents.nix-expr
         gtest
         boost
         nlohmann_json
