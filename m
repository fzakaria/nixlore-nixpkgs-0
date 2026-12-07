From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/51] sequoia-wot: pin nettle_3 for tests
Date: Mon, 07 Dec 2026 22:58:05 +0000
Message-ID: <598990.patch.ccae821698d1@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/ccae821698d173bad90ee69bce80fa9a3c0bd1ed
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-wot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index d46f7eaf99d2..53e1a3b14d9e 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -6,7 +6,7 @@
   aws-lc,
   installShellFiles,
   pkg-config,
-  nettle,
+  nettle_3,
   openssl,
   sqlite,
   gnupg,
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # dev-dependencies force crypto-nettle for tests
   checkInputs = lib.optionals (!stdenv.targetPlatform.isWindows) [
-    nettle
+    nettle_3
   ];
 
   buildFeatures = [
