From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: 4.8.1 -> 4.10.0
Date: Sun, 06 Dec 2026 16:06:55 +0000
Message-ID: <598357.patch.75776a1d0517@nixpkgs.nixlore.dev>
In-Reply-To: <598357@nixpkgs.nixlore.dev>
References: <598357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598357/commits/75776a1d0517bbbcc690331295f1de5a42c1e35e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpupad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 20a4c5bc9519..1df3b43cef51 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -54,13 +54,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpupad";
-  version = "4.8.1";
+  version = "4.10.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "gpupad";
     tag = finalAttrs.version;
-    hash = "sha256-t4UyYVxDT8Tp6A/X08/WF0vSiTuXoKymjEHrhC5sUp4=";
+    hash = "sha256-llvArysDt4tqnjJ6irFkb920hNnrT+iX0CHllB87aIU=";
     fetchSubmodules = true;
   };
 
