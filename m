From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/50] scdoc: 1.11.3 -> 1.11.4
Date: Fri, 12 Dec 2025 19:27:49 +0000
Message-ID: <470224.patch.13899472ac70@nixpkgs.nixlore.dev>
In-Reply-To: <470224@nixpkgs.nixlore.dev>
References: <470224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470224/commits/13899472ac70ca9e40ab77a78969e2da2ec7a3ef
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scdoc/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sc/scdoc/package.nix b/pkgs/by-name/sc/scdoc/package.nix
index 9324e1cef34a..9582a863a332 100644
--- a/pkgs/by-name/sc/scdoc/package.nix
+++ b/pkgs/by-name/sc/scdoc/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scdoc";
-  version = "1.11.3";
+  version = "1.11.4";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "scdoc";
     rev = finalAttrs.version;
-    hash = "sha256-MbLDhLn/JY6OcdOz9/mIPAQRp5TZ6IKuQ/FQ/R3wjGc=";
+    hash = "sha256-gldCHzLigeLKDFDcE3TYrNOEWoSt/uYIg9aTg6wwW54=";
   };
 
   outputs = [
@@ -22,11 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "LDFLAGS+=-static" "LDFLAGS+="
-  '';
-
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ]
