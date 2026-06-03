From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privoxy: 4.1.0 -> 4.2.0
Date: Wed, 03 Jun 2026 00:41:10 +0000
Message-ID: <527352.patch.91e862b3f9a3@nixpkgs.nixlore.dev>
In-Reply-To: <527352@nixpkgs.nixlore.dev>
References: <527352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527352/commits/91e862b3f9a35e4a3214623d3cd82bb1cf384737
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/privoxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/privoxy/package.nix b/pkgs/by-name/pr/privoxy/package.nix
index 9366d62919f0..d7d77f85b15b 100644
--- a/pkgs/by-name/pr/privoxy/package.nix
+++ b/pkgs/by-name/pr/privoxy/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "privoxy";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/ijbswa/Sources/${finalAttrs.version}%20%28stable%29/privoxy-${finalAttrs.version}-stable-src.tar.gz";
-    hash = "sha256-I+RoblhIx0y2gMCcKBHwNXc57P5kH5xAcu5COZCSyXs=";
+    hash = "sha256-b5Emf4H2JsQWmU24mrYvTQkkbuv0dUuBGG4ToY7pAo8=";
   };
 
   nativeBuildInputs = [
