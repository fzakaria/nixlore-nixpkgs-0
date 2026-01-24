From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage_1: 1.3.0 -> 1.3.1
Date: Sat, 24 Jan 2026 19:12:59 +0000
Message-ID: <483438.patch.b17a21db111b@nixpkgs.nixlore.dev>
In-Reply-To: <483438@nixpkgs.nixlore.dev>
References: <483438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483438/commits/b17a21db111bd12df28a7dd4ac74c1158a9d004a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v1.3.1
---
 pkgs/tools/filesystems/garage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 709ba647e060..cfa35fd8cdce 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -93,9 +93,9 @@ let
 in
 rec {
   garage_1 = generic {
-    version = "1.3.0";
-    hash = "sha256-6w+jun0UmQHmoXcokGpPM95BbQyOKefTeAelAFKxNCM=";
-    cargoHash = "sha256-mWLsOTWxzMdDfzEDu+WHJ12SVscEVfBVuOTVFbfnk0g=";
+    version = "1.3.1";
+    hash = "sha256-wkCnJmbulnhzwHvzdpzh9MRceOzmPdhOogffwhqNGPg=";
+    cargoHash = "sha256-jfYe2A6zkVgTLrWBDbahICSKCRO3FwsBPNSVFapH0Rs=";
   };
 
   garage_2 = generic {
