From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage_1: 1.3.0 -> 1.3.1
Date: Mon, 26 Jan 2026 17:23:12 +0000
Message-ID: <484086.patch.8017d969bafa@nixpkgs.nixlore.dev>
In-Reply-To: <484086@nixpkgs.nixlore.dev>
References: <484086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484086/commits/8017d969bafac70d27e914f1d4807fe2d21321b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v1.3.1
(cherry picked from commit b17a21db111bd12df28a7dd4ac74c1158a9d004a)
---
 pkgs/tools/filesystems/garage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index a7435e7207fd..800384e25b8f 100644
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
