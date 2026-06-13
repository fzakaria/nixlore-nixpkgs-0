From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arpa2cm: 1.0.7 -> 1.0.2
Date: Sat, 13 Jun 2026 01:44:10 +0000
Message-ID: <531203.patch.eabbafbaccee@nixpkgs.nixlore.dev>
In-Reply-To: <531203@nixpkgs.nixlore.dev>
References: <531203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531203/commits/eabbafbacceeab172d6ee9eb0e9f708a2d6c00dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpa2cm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arpa2cm/package.nix b/pkgs/by-name/ar/arpa2cm/package.nix
index 2e4dff0bcb96..95e9423fb644 100644
--- a/pkgs/by-name/ar/arpa2cm/package.nix
+++ b/pkgs/by-name/ar/arpa2cm/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "arpa2cm";
-  version = "1.0.7";
+  version = "1.0.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "arpa2";
     repo = "arpa2cm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JkMZUXqmrVzURVi8BJRsHprD4Jz6l83qhPxnOfq4KE4=";
+    hash = "sha256-JfA+oy685y9Igd5JHwPXm+/68zrtOqbnyII+aNamJt4=";
   };
 
   nativeBuildInputs = [ cmake ];
