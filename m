From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tls-eio: 2.1.3 -> 2.1.5
Date: Mon, 14 Sep 2026 02:21:49 +0000
Message-ID: <563067.patch.648c6eff84d3@nixpkgs.nixlore.dev>
In-Reply-To: <563067@nixpkgs.nixlore.dev>
References: <563067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563067/commits/648c6eff84d3b90352fbd8ee9d56fe93561e272f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tls/default.nix b/pkgs/development/ocaml-modules/tls/default.nix
index b845d713c0f6..7915082955dd 100644
--- a/pkgs/development/ocaml-modules/tls/default.nix
+++ b/pkgs/development/ocaml-modules/tls/default.nix
@@ -21,11 +21,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "tls";
-  version = "2.1.3";
+  version = "2.1.5";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-tls/releases/download/v${finalAttrs.version}/tls-${finalAttrs.version}.tbz";
-    hash = "sha256-kNBOBvogamm10TewF+URwUG5WeXHkp58uKFRVTIkej8=";
+    hash = "sha256-uKc7WJNRwHNQV9t0YWGLpkAzfg9xX1OXb2LEjmheqcU=";
   };
 
   propagatedBuildInputs = [
