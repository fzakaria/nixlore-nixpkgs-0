From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] tecoc: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:21 +0000
Message-ID: <568021.patch.808a44ad46c2@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/808a44ad46c2fca117d6cb7cd035130970c015f4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tecoc/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tecoc/package.nix b/pkgs/by-name/te/tecoc/package.nix
index 5aa214656277..a7df053a4525 100644
--- a/pkgs/by-name/te/tecoc/package.nix
+++ b/pkgs/by-name/te/tecoc/package.nix
@@ -81,7 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
 
       TECOC is a portable C implementation of TECO-11.
     '';
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "tecoc";
       url = "https://github.com/blakemcbride/TECOC/blob/${finalAttrs.src.rev}/doc/readme-1st.txt";
     };
     maintainers = [ ];
