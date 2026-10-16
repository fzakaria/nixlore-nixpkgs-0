From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnviewmp: 1.12.1 -> 1.12.2
Date: Fri, 16 Oct 2026 07:21:00 +0000
Message-ID: <574742.patch.6c32fc6e480f@nixpkgs.nixlore.dev>
In-Reply-To: <574742@nixpkgs.nixlore.dev>
References: <574742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574742/commits/6c32fc6e480ff0a2041bdf24f5d0af8136125a75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnviewmp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
index 436271c8fc6a..a3c5acfd4da3 100644
--- a/pkgs/by-name/xn/xnviewmp/package.nix
+++ b/pkgs/by-name/xn/xnviewmp/package.nix
@@ -25,11 +25,11 @@ let
 in
 appimageTools.wrapType2 rec {
   pname = "xnviewmp";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchurl {
     url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${version}.glibc2.34-x86_64.AppImage";
-    hash = "sha256-3iAi6/+GEaFiobk1n1aciHidOmdyDkmGKAgXvbqddQc=";
+    hash = "sha256-K7S5cdwATPdaiLzQBLgn2kzEmrYRTqAfizpQKg30qCE=";
   };
 
   nativeBuildInputs = [
