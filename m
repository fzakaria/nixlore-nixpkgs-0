From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bytesrw: 0.1.0 -> 0.2.0
Date: Tue, 29 Jul 2025 00:40:38 +0000
Message-ID: <429229.patch.9f7e584fc554@nixpkgs.nixlore.dev>
In-Reply-To: <429229@nixpkgs.nixlore.dev>
References: <429229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429229/commits/9f7e584fc5547df2f5736c595d0272721a287d47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bytesrw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bytesrw/default.nix b/pkgs/development/ocaml-modules/bytesrw/default.nix
index 4894c14df29f..7a6c555baf4a 100644
--- a/pkgs/development/ocaml-modules/bytesrw/default.nix
+++ b/pkgs/development/ocaml-modules/bytesrw/default.nix
@@ -11,13 +11,13 @@
 
 buildTopkgPackage rec {
   pname = "bytesrw";
-  version = "0.1.0";
+  version = "0.2.0";
 
   minimalOCamlVersion = "4.14.0";
 
   src = fetchzip {
     url = "https://erratique.ch/software/bytesrw/releases/bytesrw-${version}.tbz";
-    hash = "sha256-leH3uo5Q8ba22A/Mbl9pio0tW/IxCTGp77Cra7l4D80=";
+    hash = "sha256-DMQXclJV5uz/2a6XVHVnBkYgXpGRI83uzmzeed3fDxQ=";
   };
 
   # docs say these are optional, but buildTopkgPackage doesn’t handle missing
