From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.kdf: 1.1.0 -> 1.1.1
Date: Mon, 31 Aug 2026 13:53:02 +0000
Message-ID: <558403.patch.5f4f942e08c8@nixpkgs.nixlore.dev>
In-Reply-To: <558403@nixpkgs.nixlore.dev>
References: <558403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558403/commits/5f4f942e08c8b588d760a752dc38ecc55186da84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/kdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/kdf/default.nix b/pkgs/development/ocaml-modules/kdf/default.nix
index 590d86b1cf4d..7e55cc417b2b 100644
--- a/pkgs/development/ocaml-modules/kdf/default.nix
+++ b/pkgs/development/ocaml-modules/kdf/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "kdf";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/kdf/releases/download/v${finalAttrs.version}/kdf-${finalAttrs.version}.tbz";
-    hash = "sha256-mWwWW26VMoFtSuXH53Unpw0vERolWDwK63L0sCeFacU=";
+    hash = "sha256-ki79+A01uPyw7H0BQ0APRbuYbLHHFdcX1UAvERz4+OU=";
   };
 
   propagatedBuildInputs = [
