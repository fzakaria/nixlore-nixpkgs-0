From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] mona-sans: 2.0.23 -> 2.0.27
Date: Sun, 12 Jul 2026 04:37:21 +0000
Message-ID: <540948.patch.b190770adaf5@nixpkgs.nixlore.dev>
In-Reply-To: <540948@nixpkgs.nixlore.dev>
References: <540948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540948/commits/b190770adaf5871c9fd46fc96c7cec56af0614ca
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mona-sans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mona-sans/package.nix b/pkgs/by-name/mo/mona-sans/package.nix
index d8cd9f825040..409276105da9 100644
--- a/pkgs/by-name/mo/mona-sans/package.nix
+++ b/pkgs/by-name/mo/mona-sans/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mona-sans";
-  version = "2.0.23";
+  version = "2.0.27";
 
   outputs = [
     "out"
@@ -15,10 +15,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   src = fetchFromGitHub {
-    rev = finalAttrs.version;
     owner = "github";
     repo = "mona-sans";
-    sha256 = "sha256-VBbn59v1EqP2cEDqna5vSz/uSgFHmF97bsAHyOBbRt0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P5Dy38iS0Cly+Rcjg3EQSZozvdfsXwa6yz+IdgrSq4M=";
   };
 
   nativeBuildInputs = [ installFonts ];
