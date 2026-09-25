From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ocamlPackages.ssl: fix homepage
Date: Fri, 25 Sep 2026 22:06:10 +0000
Message-ID: <566982.patch.31a3582f9e47@nixpkgs.nixlore.dev>
In-Reply-To: <566982@nixpkgs.nixlore.dev>
References: <566982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566982/commits/31a3582f9e47f41fbe215276b0fb00b44076a921
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
index 163daa0e66fa..7b86332a77d1 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -35,7 +35,7 @@ buildDunePackage rec {
   '';
 
   meta = {
-    homepage = "http://savonet.rastageeks.org/";
+    homepage = "https://www.liquidsoap.info/ocaml-ssl/ssl/index.html";
     description = "OCaml bindings for libssl";
     license = with lib.licenses; [
       lgpl21Plus
