From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babeld: 1.13.1 -> 1.14
Date: Mon, 22 Jun 2026 00:50:50 +0000
Message-ID: <534092.patch.42ba44ef0649@nixpkgs.nixlore.dev>
In-Reply-To: <534092@nixpkgs.nixlore.dev>
References: <534092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534092/commits/42ba44ef064922b598acb142236fba360a216ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babeld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/babeld/package.nix b/pkgs/by-name/ba/babeld/package.nix
index 63592e1ddb78..63e0d2061451 100644
--- a/pkgs/by-name/ba/babeld/package.nix
+++ b/pkgs/by-name/ba/babeld/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "babeld";
-  version = "1.13.1";
+  version = "1.14";
 
   src = fetchurl {
     url = "https://www.irif.fr/~jch/software/files/babeld-${finalAttrs.version}.tar.gz";
-    hash = "sha256-FfJNJtoMz8Bzq83vAwnygeRoTyqnESb4JlcsTIRejdk=";
+    hash = "sha256-xO0TwEiAzMOoWplkXctkE0vqyKsGB/4ypNB+EFetc7c=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
