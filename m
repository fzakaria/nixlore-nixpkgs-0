From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.digital-dance: 1.1.3-unstable-2026-05-09 -> 1.1.3-unstable-2026-05-14
Date: Mon, 18 May 2026 19:36:27 +0000
Message-ID: <521686.patch.3d6d64389a95@nixpkgs.nixlore.dev>
In-Reply-To: <521686@nixpkgs.nixlore.dev>
References: <521686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521686/commits/3d6d64389a95efd6e0ca28e11c0dc12a413b991c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/digital-dance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/digital-dance.nix b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
index b3046c29c44d..a94bb2f3d7db 100644
--- a/pkgs/by-name/it/itgmania/themes/digital-dance.nix
+++ b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "digital-dance";
-  version = "1.1.3-unstable-2026-05-09";
+  version = "1.1.3-unstable-2026-05-14";
 
   src = fetchFromCodeberg {
     owner = "JNero";
     repo = "Digital-Dance-ITGMania";
-    rev = "aca637dc8f2b47a254bead472da6129f28fa55fd";
-    hash = "sha256-uKweTqF4q0YsOIOpEi5v+N60YvctDF9stcP+GYlUuO4=";
+    rev = "02e2c0a2177429a42d69a3aeea582759ed646c18";
+    hash = "sha256-aw+nzABmDTsdn7hPI2B61S5HtzixTl3/JCOSFH5mNB0=";
   };
 
   postInstall = ''
