From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geomyidae: 0.96 -> 0.99
Date: Mon, 11 Aug 2025 00:43:34 +0000
Message-ID: <432661.patch.49a15612e1e5@nixpkgs.nixlore.dev>
In-Reply-To: <432661@nixpkgs.nixlore.dev>
References: <432661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432661/commits/49a15612e1e516cb4bc4d6a0fdeaa5b60dd6f838
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geomyidae/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geomyidae/package.nix b/pkgs/by-name/ge/geomyidae/package.nix
index 14edcd922a06..a64bfc0e8291 100644
--- a/pkgs/by-name/ge/geomyidae/package.nix
+++ b/pkgs/by-name/ge/geomyidae/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "geomyidae";
-  version = "0.96";
+  version = "0.99";
 
   src = fetchurl {
     url = "gopher://bitreich.org/9/scm/geomyidae/tag/geomyidae-v${version}.tar.gz";
-    hash = "sha256-O6zccrz5qrtvafNQvM50U2JfG42LAWJJ/DXfiDKh4dc=";
+    hash = "sha256-QnAUqvyi+b14kIjqnreY6adFl62glRiuX9QiVamR6zw=";
   };
 
   buildInputs = [ libressl ];
