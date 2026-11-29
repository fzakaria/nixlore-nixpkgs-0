From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcdr: 2.4.0 -> 2.5.0
Date: Sun, 29 Nov 2026 18:12:23 +0000
Message-ID: <595158.patch.208390650149@nixpkgs.nixlore.dev>
In-Reply-To: <595158@nixpkgs.nixlore.dev>
References: <595158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595158/commits/2083906501495c326460977ca0c913f09b4f16d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5cb654abda9e5e69740550dc84ec3d3d6f57a2f5)
---
 pkgs/by-name/fa/fastcdr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastcdr/package.nix b/pkgs/by-name/fa/fastcdr/package.nix
index 8d89f525b408..32c83cfc22eb 100644
--- a/pkgs/by-name/fa/fastcdr/package.nix
+++ b/pkgs/by-name/fa/fastcdr/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastcdr";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "eProsima";
     repo = "Fast-CDR";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ncfy3FuBmxIfpyglcHwBoFzkSioWhxcrL2osKAn5vZU=";
+    hash = "sha256-pIDXeZNllda010T9/arRgvtM3ar9/pAYvhcN7YbD30g=";
   };
 
   patches = [
