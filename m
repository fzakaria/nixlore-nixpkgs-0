From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmodmap: 1.0.11 -> 1.0.12
Date: Sat, 25 Jul 2026 14:53:19 +0000
Message-ID: <545628.patch.a94b09f8d515@nixpkgs.nixlore.dev>
In-Reply-To: <545628@nixpkgs.nixlore.dev>
References: <545628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545628/commits/a94b09f8d5157474486eac8841040df7bb7f03bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmodmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmodmap/package.nix b/pkgs/by-name/xm/xmodmap/package.nix
index eb6e40c439a6..9ecb77001d99 100644
--- a/pkgs/by-name/xm/xmodmap/package.nix
+++ b/pkgs/by-name/xm/xmodmap/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmodmap";
-  version = "1.0.11";
+  version = "1.0.12";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xmodmap-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mi+BaPewvDgoKIR0A5Astr8XXhdlizYYnqyH7dqHfoE=";
+    hash = "sha256-/FS5tbvyrli6j51CvQUcQcdDg3dADELBfXSW0Z4bs84=";
   };
 
   strictDeps = true;
