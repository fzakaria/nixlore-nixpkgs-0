From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-overlayfs: 1.16 -> 1.17
Date: Thu, 30 Jul 2026 21:08:49 +0000
Message-ID: <547536.patch.dc47d588aa49@nixpkgs.nixlore.dev>
In-Reply-To: <547536@nixpkgs.nixlore.dev>
References: <547536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547536/commits/dc47d588aa49c2a4fda918f3969133799c8319c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9af850c21dfaf9c3e26e3f1d65eb0ee8a124b3b6)
---
 pkgs/by-name/fu/fuse-overlayfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fuse-overlayfs/package.nix b/pkgs/by-name/fu/fuse-overlayfs/package.nix
index e089ea653761..f151dbfca6e5 100644
--- a/pkgs/by-name/fu/fuse-overlayfs/package.nix
+++ b/pkgs/by-name/fu/fuse-overlayfs/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuse-overlayfs";
-  version = "1.16";
+  version = "1.17";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "fuse-overlayfs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FwAv5PmiBz25PNH/IEIV6cHjhlE+1mDTrgvR2vN++ZY=";
+    hash = "sha256-oXSqyxe5+hsuFXKajuviqh2nKIz8Kw6rjLnb6XTF6GI=";
   };
 
   nativeBuildInputs = [
