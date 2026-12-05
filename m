From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croaring: 5.5.5 -> 5.6.0
Date: Sat, 05 Dec 2026 13:28:59 +0000
Message-ID: <597926.patch.79772eb0edeb@nixpkgs.nixlore.dev>
In-Reply-To: <597926@nixpkgs.nixlore.dev>
References: <597926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597926/commits/79772eb0edeb6e05f7ef77c2647ff8d882966488
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60ad3f72732bc838c263f91df8d2f38e1a9f89b2)
---
 pkgs/by-name/cr/croaring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/croaring/package.nix b/pkgs/by-name/cr/croaring/package.nix
index 6d1d0cd8aed4..46fbba9844cd 100644
--- a/pkgs/by-name/cr/croaring/package.nix
+++ b/pkgs/by-name/cr/croaring/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "croaring";
-  version = "5.5.5";
+  version = "5.6.0";
 
   src = fetchFromGitHub {
     owner = "RoaringBitmap";
     repo = "CRoaring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uItWuXAGzW2G8aR5g4/olbGA0zIePysKXAyUYNwd2BA=";
+    hash = "sha256-6tJLb3UIBBzIpJ54S+1FdtFYKF1N1hv7YwSJtdieadg=";
   };
 
   # roaring.pc.in cannot handle absolute CMAKE_INSTALL_*DIRs, nor
