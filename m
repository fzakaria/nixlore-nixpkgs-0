From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfhummus: 4.9.0 -> 4.9.1
Date: Mon, 21 Sep 2026 08:21:59 +0000
Message-ID: <565452.patch.a9cf18d8c9f2@nixpkgs.nixlore.dev>
In-Reply-To: <565452@nixpkgs.nixlore.dev>
References: <565452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565452/commits/a9cf18d8c9f227787df53a3f3486b287fdf0cafa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfhummus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfhummus/package.nix b/pkgs/by-name/pd/pdfhummus/package.nix
index 8ca2ac92daeb..91036662da4d 100644
--- a/pkgs/by-name/pd/pdfhummus/package.nix
+++ b/pkgs/by-name/pd/pdfhummus/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdfhummus";
-  version = "4.9.0";
+  version = "4.9.1";
 
   src = fetchFromGitHub {
     owner = "galkahana";
     repo = "PDF-Writer";
     rev = "v${version}";
-    hash = "sha256-CUxgJsY9/KzshrMyRPP2SFwQUtjBThW9qg/IkQkjcwk=";
+    hash = "sha256-3A5KyY1w5FKsa4CMOOrwoadMjbIShH8MzntDE1asCqs=";
   };
 
   nativeBuildInputs = [
