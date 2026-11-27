From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaru-theme: 26.10.3 -> 27.04.0
Date: Fri, 27 Nov 2026 07:04:08 +0000
Message-ID: <593992.patch.c39807ea1df5@nixpkgs.nixlore.dev>
In-Reply-To: <593992@nixpkgs.nixlore.dev>
References: <593992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593992/commits/c39807ea1df58a1db7ee5c196b84f90b29d49c3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaru-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
index 9942d479a118..8bdf54ea8d0b 100644
--- a/pkgs/by-name/ya/yaru-theme/package.nix
+++ b/pkgs/by-name/ya/yaru-theme/package.nix
@@ -16,13 +16,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "yaru";
-  version = "26.10.3";
+  version = "27.04.0";
 
   src = fetchFromGitHub {
     owner = "ubuntu";
     repo = "yaru";
     tag = finalAttrs.version;
-    hash = "sha256-E8CYl0i9/UzlwhnmBl8IDDeAoB9AxOWAbOnPm2HOcz0=";
+    hash = "sha256-BmTMdI+ejLbHM600ydnOzsty7dINs0Qhpsr+VgqG0No=";
   };
 
   __structuredAttrs = true;
