From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.digital-dance: 1.1.3-unstable-2026-04-19 -> 1.1.3-unstable-2026-04-29
Date: Sat, 02 May 2026 02:00:00 +0000
Message-ID: <515705.patch.fa52bac5d95e@nixpkgs.nixlore.dev>
In-Reply-To: <515705@nixpkgs.nixlore.dev>
References: <515705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515705/commits/fa52bac5d95eaa20894f907c2c7537f35ad7285a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/digital-dance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/digital-dance.nix b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
index 9061c8a7e7e0..f0144e4acd46 100644
--- a/pkgs/by-name/it/itgmania/themes/digital-dance.nix
+++ b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "digital-dance";
-  version = "1.1.3-unstable-2026-04-19";
+  version = "1.1.3-unstable-2026-04-29";
 
   src = fetchFromCodeberg {
     owner = "JNero";
     repo = "Digital-Dance-ITGMania";
-    rev = "bfce7a6d719189a3eec1577b54256941e8d602a5";
-    hash = "sha256-yrXdU73Jokm+nMMi8mtxdEL5+xuFj4sHIW+/nulcJJI=";
+    rev = "a26bc9f19be8b899ed5af35c01cdd21fe48ec94f";
+    hash = "sha256-4A87hM+yG6mKfYdC2fZ5lhSDVVH4FPtXStkjC95CcLs=";
   };
 
   postInstall = ''
