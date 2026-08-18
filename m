From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatk: 4.6.2.0 -> 4.7.0.0
Date: Tue, 18 Aug 2026 05:02:12 +0000
Message-ID: <553800.patch.1db88eb49aac@nixpkgs.nixlore.dev>
In-Reply-To: <553800@nixpkgs.nixlore.dev>
References: <553800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553800/commits/1db88eb49aacce19d924532a1cdb58617651d5d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gatk/package.nix b/pkgs/by-name/ga/gatk/package.nix
index 5348d9b147ad..e7faf5b40aa0 100644
--- a/pkgs/by-name/ga/gatk/package.nix
+++ b/pkgs/by-name/ga/gatk/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gatk";
-  version = "4.6.2.0";
+  version = "4.7.0.0";
   src = fetchzip {
     url = "https://github.com/broadinstitute/gatk/releases/download/${finalAttrs.version}/gatk-${finalAttrs.version}.zip";
-    sha256 = "sha256-I2p7BLh4q0i8qn1fTbzsaKVnCkMrPIxEpBUjOxNxgxI=";
+    sha256 = "sha256-tOiI2O2Ey5fz/I+FbiqqbnXcZXnJ5k0efI7MQ1tRie0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
