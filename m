From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fna3d: 26.09 -> 26.10
Date: Sat, 03 Oct 2026 18:55:26 +0000
Message-ID: <569925.patch.493db7bbccaa@nixpkgs.nixlore.dev>
In-Reply-To: <569925@nixpkgs.nixlore.dev>
References: <569925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569925/commits/493db7bbccaabc064de6ef1d19b6329475ec24dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fna3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
index de646354deac..7f60540542db 100644
--- a/pkgs/by-name/fn/fna3d/package.nix
+++ b/pkgs/by-name/fn/fna3d/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fna3d";
-  version = "26.09";
+  version = "26.10";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FNA3D";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-lOnFtDGX/ygHBOZDKPQd+rkK779OH5BqJNdPeQQjZLs=";
+    hash = "sha256-bc9UhGJxPrBkvLORMEsDfG7XB2QYNtX7e6eYGws7lxI=";
   };
 
   cmakeFlags = [
