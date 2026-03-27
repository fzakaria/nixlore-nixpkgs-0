From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fstar:_2025.12.15_=E2=86=92_2026.03.24?=
Date: Fri, 27 Mar 2026 22:50:16 +0000
Message-ID: <504241.patch.1681ce8a9efd@nixpkgs.nixlore.dev>
In-Reply-To: <504241@nixpkgs.nixlore.dev>
References: <504241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504241/commits/1681ce8a9efd65abe0438ba9d9ef4420aa5ad453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fstar/package.nix b/pkgs/by-name/fs/fstar/package.nix
index b694bf7cdbf0..d03a9c699821 100644
--- a/pkgs/by-name/fs/fstar/package.nix
+++ b/pkgs/by-name/fs/fstar/package.nix
@@ -13,19 +13,19 @@
 
 let
   # The version of ocaml fstar uses.
-  ocamlPackages = ocaml-ng.ocamlPackages_5_3;
+  ocamlPackages = ocaml-ng.ocamlPackages_5_4;
 
   fstarZ3 = callPackage ./z3 { };
 in
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "fstar";
-  version = "2025.12.15";
+  version = "2026.03.24";
 
   src = fetchFromGitHub {
     owner = "FStarLang";
     repo = "FStar";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UuwDX6178YMhEQqpEOATswzoUNpEECq7Nyh2yk5gKRg=";
+    hash = "sha256-b+LQ6X1yHUdBlQp+bA9KbRu6vhB3CwipN7pAxWxR2Nk=";
   };
 
   nativeBuildInputs = [
