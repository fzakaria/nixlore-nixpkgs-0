From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.conan-cli: 0.0.7 -> 0.0.8
Date: Wed, 26 Aug 2026 14:34:13 +0000
Message-ID: <556749.patch.a1811efd11fc@nixpkgs.nixlore.dev>
In-Reply-To: <556749@nixpkgs.nixlore.dev>
References: <556749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556749/commits/a1811efd11fc70b9a42b500ae22be047c4d5cb10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/conan/default.nix b/pkgs/development/ocaml-modules/conan/default.nix
index f9a1d16b6d2e..9372359f6a3d 100644
--- a/pkgs/development/ocaml-modules/conan/default.nix
+++ b/pkgs/development/ocaml-modules/conan/default.nix
@@ -13,11 +13,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "conan";
-  version = "0.0.7";
+  version = "0.0.8";
 
   src = fetchurl {
     url = "https://github.com/mirage/conan/releases/download/v${finalAttrs.version}/conan-${finalAttrs.version}.tbz";
-    hash = "sha256-4ZbyGLnPRImRQ8vO71i+jlEWYB/FJCSelY7uBuH4dBU=";
+    hash = "sha256-R4xt2sT7PD9D6ffHG+GqMJ0Y8JtH4Jf8mz5dzQR1N8U=";
   };
 
   propagatedBuildInputs = [
