From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hol_light: use OCaml 5.4
Date: Thu, 20 Aug 2026 06:39:30 +0000
Message-ID: <554609.patch.8b4b3fabf3c6@nixpkgs.nixlore.dev>
In-Reply-To: <554609@nixpkgs.nixlore.dev>
References: <554609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554609/commits/8b4b3fabf3c6d5969f0d34f7164be183144fb1bf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hol_light/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hol_light/package.nix b/pkgs/by-name/ho/hol_light/package.nix
index 9cf947c92052..774b66c67c7e 100644
--- a/pkgs/by-name/ho/hol_light/package.nix
+++ b/pkgs/by-name/ho/hol_light/package.nix
@@ -4,13 +4,13 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   writeText,
-  ocamlPackages,
+  ocaml-ng,
   ledit,
   bash,
 }:
 
 let
-  inherit (ocamlPackages)
+  inherit (ocaml-ng.ocamlPackages_5_4)
     ocaml
     findlib
     zarith
