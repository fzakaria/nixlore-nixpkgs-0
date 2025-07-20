From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasm: 2.3.7 -> 2.3.8
Date: Sun, 20 Jul 2025 13:11:10 +0000
Message-ID: <426925.patch.d4d12616d8ad@nixpkgs.nixlore.dev>
In-Reply-To: <426925@nixpkgs.nixlore.dev>
References: <426925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426925/commits/d4d12616d8ad4dbffaeb4ffdf97cae64f9af61ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index d03ea5890e21..3f1b57e795d6 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rasm";
-  version = "2.3.7";
+  version = "2.3.8";
 
   src = fetchFromGitHub {
     owner = "EdouardBERGE";
     repo = "rasm";
     rev = "v${version}";
-    hash = "sha256-KW33PrQply22PYKmz+KLImesSR275SwgLGc/dsBO3Tw=";
+    hash = "sha256-g44xSNpoSLBDQuNGlOIeavFtmlljowuRgce6/2lUt0M=";
   };
 
   # by default the EXEC variable contains `rasm.exe`
