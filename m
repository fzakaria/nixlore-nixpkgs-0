From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reframe: 1.21.0 -> 1.21.1
Date: Thu, 03 Dec 2026 08:19:34 +0000
Message-ID: <596977.patch.c0f1f926c5ad@nixpkgs.nixlore.dev>
In-Reply-To: <596977@nixpkgs.nixlore.dev>
References: <596977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596977/commits/c0f1f926c5ad4139ac6c8a8b554da4447fae9958
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reframe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reframe/package.nix b/pkgs/by-name/re/reframe/package.nix
index b5a5e2d8a1e6..39d72414e7b6 100644
--- a/pkgs/by-name/re/reframe/package.nix
+++ b/pkgs/by-name/re/reframe/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reframe";
-  version = "1.21.0";
+  version = "1.21.1";
 
   src = fetchFromGitHub {
     owner = "AlynxZhou";
     repo = "reframe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xp1KIxkvWBuP6nCtS/BtuIaVXuGchnupREw50VbrDBE=";
+    hash = "sha256-gtGWS3xflfvVTMw5QRoHDkHyrrdZOQZO5EGHH3/J/UQ=";
     fetchSubmodules = true;
   };
 
