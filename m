From: "Droid-HK47" <167867789+Droid-HK47@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleuthkit: 4.12.1 -> 4.14.0
Date: Wed, 31 Dec 2025 03:50:48 +0000
Message-ID: <475475.patch.96a69246b1b9@nixpkgs.nixlore.dev>
In-Reply-To: <475475@nixpkgs.nixlore.dev>
References: <475475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475475/commits/96a69246b1b93f4e598b7a9c5749c16d68e225d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bb0b203b87483b7d53728c48cbf12834395d01c)
---
 pkgs/by-name/sl/sleuthkit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/sleuthkit/package.nix b/pkgs/by-name/sl/sleuthkit/package.nix
index eead5b157658..2241c3c18c69 100644
--- a/pkgs/by-name/sl/sleuthkit/package.nix
+++ b/pkgs/by-name/sl/sleuthkit/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sleuthkit";
-  version = "4.12.1"; # Note: when updating don't forget to also update the rdeps outputHash
+  version = "4.14.0"; # Note: when updating don't forget to also update the rdeps outputHash
 
   src = fetchFromGitHub {
     owner = "sleuthkit";
     repo = "sleuthkit";
     rev = "sleuthkit-${finalAttrs.version}";
-    hash = "sha256-q51UY2lIcLijycNaq9oQIwUXpp/1mfc3oPN4syOPF44=";
+    hash = "sha256-WvGVEDuhpmcyPOaihDruBbQbcj7s+Zkt2/D5CIsu0u8=";
   };
 
   # Fetch libraries using a fixed output derivation
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-mc/KQrwn3xpPI0ngOLcpoQDaJJm/rM8XgaX//5PiRZk=";
+    outputHash = "sha256-HfO8yWlL16NuXQ+NWIHwii69Vfb1vvSmNC3+6p0ALdg=";
   };
 
   postUnpack = ''
