From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radian: 0.6.15 -> 0.6.16
Date: Wed, 06 May 2026 04:40:27 +0000
Message-ID: <517133.patch.fe1a2a8377bc@nixpkgs.nixlore.dev>
In-Reply-To: <517133@nixpkgs.nixlore.dev>
References: <517133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517133/commits/fe1a2a8377bc0f6d83acd5105c75437f39e08df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
index 3c33212371f0..5f3d4ebde9ba 100644
--- a/pkgs/by-name/ra/radian/package.nix
+++ b/pkgs/by-name/ra/radian/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "radian";
-  version = "0.6.15";
+  version = "0.6.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "radian";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9dpLQ3QRppvwOw4THASfF8kCkIVZmWLALLRwy1LRPiE=";
+    hash = "sha256-7c708kgOv3ZK9AakGrI5RaA8MviXAbBBLi5XIW/7jh0=";
   };
 
   build-system = with python3Packages; [
