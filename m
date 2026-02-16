From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_ocamlPackages.ocamlformat-mlx:_0.28.1.1_=E2=86=92_0?= =?utf-8?q?.28.1.2?=
Date: Mon, 16 Feb 2026 08:33:00 +0000
Message-ID: <490969.patch.0d18d89ecbc0@nixpkgs.nixlore.dev>
In-Reply-To: <490969@nixpkgs.nixlore.dev>
References: <490969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490969/commits/0d18d89ecbc0bd511cced1dfed8a21fc813ff185
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/ocamlformat-mlx/lib.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
index 4a20c3721d28..67edf4f8e63e 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
@@ -22,16 +22,15 @@
   camlp-streams,
   odoc,
 }:
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ocamlformat-mlx-lib";
-  version = "0.28.1.1";
-  minimalOcamlVersion = "4.08";
+  version = "0.28.1.2";
 
   src = fetchFromGitHub {
     owner = "ocaml-mlx";
     repo = "ocamlformat-mlx";
-    tag = version;
-    hash = "sha256-WmY8H8Ved7/f8gTnOxoogokC0Up4BOBdM0Q6mQmZGvc=";
+    tag = finalAttrs.version;
+    hash = "sha256-IxX8FD7v9evHFTCnTJBtnUMUUTWI34zIifpciuJCuhs=";
   };
 
   propagatedBuildInputs = [
@@ -67,4 +66,4 @@ buildDunePackage rec {
     ];
     license = lib.licenses.mit;
   };
-}
+})
