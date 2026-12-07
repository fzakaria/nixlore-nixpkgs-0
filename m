From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/38] fzssh: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:11 +0000
Message-ID: <598990.patch.a78b11e5729e@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/a78b11e5729eccb5de0346d348c2ab8ece44bd9e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225811.mKB2LZ_a96Bedkes6zbiPlvgdy0QnwVzx5UnhP8Nn98@z>

---
 pkgs/by-name/fz/fzssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index fa0b1ac2cc6a..57fe499c49fe 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -5,7 +5,7 @@
   libargon2,
   libfilezilla,
   meson,
-  nettle,
+  nettle_4,
   ninja,
   pkg-config,
   stdenv,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libargon2
     libfilezilla
-    nettle
+    nettle_4
   ];
 
   doCheck = true;
