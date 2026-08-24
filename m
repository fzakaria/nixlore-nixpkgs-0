From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arpa2cm: 1.0.7 -> 1.0.2
Date: Mon, 24 Aug 2026 09:34:49 +0000
Message-ID: <556006.patch.80c6abff866e@nixpkgs.nixlore.dev>
In-Reply-To: <556006@nixpkgs.nixlore.dev>
References: <556006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556006/commits/80c6abff866e4a0a75ab94a21fc36298415e7421
X-GitHub-Login: lukas-sgx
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
