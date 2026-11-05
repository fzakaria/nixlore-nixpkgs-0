From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] faudio: 26.05 -> 26.11
Date: Thu, 05 Nov 2026 08:14:19 +0000
Message-ID: <583510.patch.f2c4b4f65785@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/f2c4b4f657852daa816229f74fd7d2dcd805858b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faudio/package.nix b/pkgs/by-name/fa/faudio/package.nix
index 946d585ca59a..db94e54caa43 100644
--- a/pkgs/by-name/fa/faudio/package.nix
+++ b/pkgs/by-name/fa/faudio/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "faudio";
-  version = "26.05";
+  version = "26.11";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FAudio";
     tag = finalAttrs.version;
-    hash = "sha256-VrY6NbmnUk6fUEa3+NukcuPRaH+RbFrT9bnN4Rnuxuk=";
+    hash = "sha256-EpS6f3WXrbOdBZRLgNN3CgpItdtmFaW+TIlY8Et5/vY=";
   };
 
   nativeBuildInputs = [ cmake ];
