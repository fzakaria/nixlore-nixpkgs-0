From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocaml: default to version 5.5
Date: Thu, 20 Aug 2026 06:39:32 +0000
Message-ID: <554609.patch.854009ea6a1d@nixpkgs.nixlore.dev>
In-Reply-To: <554609@nixpkgs.nixlore.dev>
References: <554609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554609/commits/854009ea6a1d6e752828e46eab07a743e0ea07bd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ocaml-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0709daa1beba..c0db2e6780de 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2422,7 +2422,7 @@ rec {
 
   ocamlPackages_latest = ocamlPackages_5_5;
 
-  ocamlPackages = ocamlPackages_5_4;
+  ocamlPackages = ocamlPackages_5_5;
 
   # We still have packages that rely on unsafe-string, which is deprecated in OCaml 4.06.0.
   # Below are aliases for porting them to the latest versions of the OCaml 4 series.
