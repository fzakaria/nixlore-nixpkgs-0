From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ocamlPackages.caqti-async: disable for OCaml 5.0
Date: Wed, 30 Sep 2026 07:51:29 +0000
Message-ID: <568522.patch.ab824167818a@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/ab824167818a9b9ecd750f3c127cdba1bc03e177
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/caqti/async.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/caqti/async.nix b/pkgs/development/ocaml-modules/caqti/async.nix
index 008110e38465..097246fd99f6 100644
--- a/pkgs/development/ocaml-modules/caqti/async.nix
+++ b/pkgs/development/ocaml-modules/caqti/async.nix
@@ -10,7 +10,7 @@ buildDunePackage {
   pname = "caqti-async";
   inherit (caqti) version src;
 
-  minimalOCamlVersion = "5.0";
+  minimalOCamlVersion = "5.1";
 
   propagatedBuildInputs = [
     async_kernel
