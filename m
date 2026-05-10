From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.digital-dance: 1.1.3-unstable-2026-04-29 -> 1.1.3-unstable-2026-05-09
Date: Sun, 10 May 2026 12:11:54 +0000
Message-ID: <518674.patch.b12ba4c3363f@nixpkgs.nixlore.dev>
In-Reply-To: <518674@nixpkgs.nixlore.dev>
References: <518674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518674/commits/b12ba4c3363f2b28d201a6692ce5bd48a9a67adf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/digital-dance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/digital-dance.nix b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
index f0144e4acd46..b3046c29c44d 100644
--- a/pkgs/by-name/it/itgmania/themes/digital-dance.nix
+++ b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "digital-dance";
-  version = "1.1.3-unstable-2026-04-29";
+  version = "1.1.3-unstable-2026-05-09";
 
   src = fetchFromCodeberg {
     owner = "JNero";
     repo = "Digital-Dance-ITGMania";
-    rev = "a26bc9f19be8b899ed5af35c01cdd21fe48ec94f";
-    hash = "sha256-4A87hM+yG6mKfYdC2fZ5lhSDVVH4FPtXStkjC95CcLs=";
+    rev = "aca637dc8f2b47a254bead472da6129f28fa55fd";
+    hash = "sha256-uKweTqF4q0YsOIOpEi5v+N60YvctDF9stcP+GYlUuO4=";
   };
 
   postInstall = ''
