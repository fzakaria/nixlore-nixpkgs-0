From: "Ratakor" <ratakor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pmount: Update patches from debian
Date: Fri, 15 Aug 2025 00:10:38 +0000
Message-ID: <433847.patch.64df704a2504@nixpkgs.nixlore.dev>
In-Reply-To: <433847@nixpkgs.nixlore.dev>
References: <433847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433847/commits/64df704a2504e738f7fcdb205257bbff949def3c
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmount/package.nix | 34 ++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pm/pmount/package.nix b/pkgs/by-name/pm/pmount/package.nix
index b1b56d4a6a7f..30f3ec0a8c70 100644
--- a/pkgs/by-name/pm/pmount/package.nix
+++ b/pkgs/by-name/pm/pmount/package.nix
@@ -31,25 +31,41 @@ stdenv.mkDerivation rec {
         { name, hash }:
         fetchpatch {
           inherit name hash;
-          url = "https://salsa.debian.org/debian/pmount/-/raw/ba05283d4a53aba5349d4397a98d9f45206fb29f/debian/patches/${name}";
+          url = "https://salsa.debian.org/debian/pmount/-/raw/430e4634aa7a2e6a5a91852c5b0fd3698b186000/debian/patches/${name}";
         };
     in
     map fetchDebPatch [
       {
-        name = "10_fix-spelling-binary-errors.patch";
-        hash = "sha256-G4GsUe1ZdYB7Qv333X1hUjOELITR8A2pqyfEnMDTwHI=";
+        name = "02-fix-spelling-binary-errors.patch";
+        hash = "sha256-ukGHDqsG3Eo/0bhv2GPwX0N6uZOI+3BowMY+l1wtd9o=";
       }
       {
-        name = "20_fix-spelling-manpage-error.patch";
-        hash = "sha256-9phF8s7MFSjkhPP24cipeBUps5W1L7YmAE0B1QPx5jk=";
+        name = "03-fix-spelling-manpage-error.patch";
+        hash = "sha256-rsa3t165+yWBOnRV3SnOMmYSuNuydZtnOdydUzcjDaQ=";
       }
       {
-        name = "fix-implicit-function-declaration.patch";
-        hash = "sha256-kdwdS9G1X5RtQFKzF6oMIUubGNP7n1ZQNHu8sN1oV4Q=";
+        name = "04-fix-implicit-function-declaration.patch";
+        hash = "sha256-Le8gVIW72oZGymN7gM5uOGNEhrzOTirnilNedUkSpco=";
       }
       {
-        name = "30_exfat-support.patch";
-        hash = "sha256-kg9gLhOtdrEDlZfUnT910xI5rNR1zgKKRx2kvFQjbi8=";
+        name = "05-exfat-support.patch";
+        hash = "sha256-Yl9QuA8tMIej4nQIbYibcUVFJdgnVaN+34/xoJp5NbU=";
+      }
+      {
+        name = "06-C99-implicit-function-declaration-fixes.patch";
+        hash = "sha256-xFFfl9BkBqbUSAKaJwvKNgHyWbxUO5wKyEpwz3anwdM=";
+      }
+      {
+        name = "07-Add-probing-for-Btrfs.patch";
+        hash = "sha256-9SKyLAVmZTGgsAi9aCxkw1OzWVcegoZy2DaupiS9kPA=";
+      }
+      {
+        name = "08-Support-btlkOpen-alongside-of-luksOpen.patch";
+        hash = "sha256-2PJky3lRUKkOB2Js86XN8gqmYMxpsUbLJ39XnrirCDw=";
+      }
+      {
+        name = "09-Probe-for-f2fs.patch";
+        hash = "sha256-VMnrSEaIPwEfbUi+Q88vQdSBQgq4+jJ19Bjc/ueemnw=";
       }
     ];
 
