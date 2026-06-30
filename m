From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arpa2cm: 1.0.7 -> 1.0.2
Date: Tue, 30 Jun 2026 05:13:40 +0000
Message-ID: <536895.patch.9a12be9ea778@nixpkgs.nixlore.dev>
In-Reply-To: <536895@nixpkgs.nixlore.dev>
References: <536895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536895/commits/9a12be9ea778ed546f592403edb588db70ac0802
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
