From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfhummus: 4.9.1 -> 4.9.2
Date: Sat, 21 Nov 2026 08:33:24 +0000
Message-ID: <591207.patch.600a3d3ddded@nixpkgs.nixlore.dev>
In-Reply-To: <591207@nixpkgs.nixlore.dev>
References: <591207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591207/commits/600a3d3dddedd1cef10f906e89f8db386342d19b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfhummus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfhummus/package.nix b/pkgs/by-name/pd/pdfhummus/package.nix
index 91036662da4d..89a97326d987 100644
--- a/pkgs/by-name/pd/pdfhummus/package.nix
+++ b/pkgs/by-name/pd/pdfhummus/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdfhummus";
-  version = "4.9.1";
+  version = "4.9.2";
 
   src = fetchFromGitHub {
     owner = "galkahana";
     repo = "PDF-Writer";
     rev = "v${version}";
-    hash = "sha256-3A5KyY1w5FKsa4CMOOrwoadMjbIShH8MzntDE1asCqs=";
+    hash = "sha256-Od2Fqa8BdafsdDBXMFeG2hjx4C8JoDR4tqqqHJsN53M=";
   };
 
   nativeBuildInputs = [
