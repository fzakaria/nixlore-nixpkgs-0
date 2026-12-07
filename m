From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/51] fzssh: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:24 +0000
Message-ID: <598990.patch.239d20942e07@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/239d20942e07185ee21382405d14c0028a46c87f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
