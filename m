From: "Marko Muller" <mx2uller@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sview: 26_02 -> 26.07
Date: Thu, 16 Jul 2026 17:53:51 +0000
Message-ID: <542664.patch.0df8d818864e@nixpkgs.nixlore.dev>
In-Reply-To: <542664@nixpkgs.nixlore.dev>
References: <542664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542664/commits/0df8d818864e5b83f527ad24d6025320247e590c
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
index b6ed4983857c..5b5ca6de1f33 100644
--- a/pkgs/by-name/sv/sview/package.nix
+++ b/pkgs/by-name/sv/sview/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sview";
-  version = "26_02";
+  version = "26.07";
 
   src = fetchFromGitHub {
     owner = "gkv311";
     repo = "sview";
-    tag = version;
-    hash = "sha256-UIA8bDGYVN8Zw23PkKprYrvcMubHzoquaSArLShu+aw=";
+    tag = lib.replaceString "." "_" version;
+    hash = "sha256-Kyz+FHYpBKKAyHMEM0DTKNNIAw4/tORxeCOFOLySspY=";
   };
 
   droidSansFallback = fetchurl {
