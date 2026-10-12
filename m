From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prototext: 0.3.0 -> 0.3.2
Date: Mon, 12 Oct 2026 00:54:05 +0000
Message-ID: <573035.patch.693c7d7ce815@nixpkgs.nixlore.dev>
In-Reply-To: <573035@nixpkgs.nixlore.dev>
References: <573035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573035/commits/693c7d7ce8152df430e4392113274fba900e37ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prototext/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prototext/package.nix b/pkgs/by-name/pr/prototext/package.nix
index b1b587f27e46..2d86340c8f06 100644
--- a/pkgs/by-name/pr/prototext/package.nix
+++ b/pkgs/by-name/pr/prototext/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prototext";
-  version = "0.3.0";
+  version = "0.3.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "prototools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ka/Pg/YMrRPYaUO4M1fdevLSPyZ+8XhWYa2EQu3Xq6o=";
+    hash = "sha256-wNeO5GUz0XkUpdiIGp4xWXf7Ol2pmfnqspCbeTAKmKs=";
   };
 
-  cargoHash = "sha256-5DgWKXYzrEB/3l2uDs2vc/VwRMlZ5trwJhor4ZnHEaw=";
+  cargoHash = "sha256-4F/ZRjvaFPTJALcRZ0j8bMwIRAaTTghf4fCbx2+6z3M=";
 
   cargoBuildFlags = [
     "-p"
