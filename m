From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.synchronizer: 0.2 -> 0.3
Date: Mon, 16 Feb 2026 15:42:09 +0000
Message-ID: <491083.patch.49d0a9ff95ba@nixpkgs.nixlore.dev>
In-Reply-To: <491083@nixpkgs.nixlore.dev>
References: <491083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491083/commits/49d0a9ff95ba43c94b1cc750791333bf73877ab1
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/synchronizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/synchronizer/default.nix b/pkgs/development/ocaml-modules/synchronizer/default.nix
index 519c55ba9bdf..46a59432947b 100644
--- a/pkgs/development/ocaml-modules/synchronizer/default.nix
+++ b/pkgs/development/ocaml-modules/synchronizer/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "synchronizer";
-  version = "0.2";
+  version = "0.3";
 
   minimalOCamlVersion = "5.1";
 
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "OCamlPro";
     repo = "synchronizer";
     tag = finalAttrs.version;
-    hash = "sha256-0XtPHpDlyH1h8W2ZlRvJbZjCN9WP5mzk2N01WFd8eLQ=";
+    hash = "sha256-zomP15CRV6pFK3yk9hMCSDHPk11hEqXiRw8vr2Dg0CI=";
   };
 
   propagatedBuildInputs = [
