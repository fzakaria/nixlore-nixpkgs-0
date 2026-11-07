From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fna3d: 26.10 -> 26.11
Date: Sat, 07 Nov 2026 11:48:07 +0000
Message-ID: <584404.patch.530ee3d107ba@nixpkgs.nixlore.dev>
In-Reply-To: <584404@nixpkgs.nixlore.dev>
References: <584404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584404/commits/530ee3d107ba9c9e84be11483009f3741ee5a479
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fna3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
index 7f60540542db..aa7a21d4d0a0 100644
--- a/pkgs/by-name/fn/fna3d/package.nix
+++ b/pkgs/by-name/fn/fna3d/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fna3d";
-  version = "26.10";
+  version = "26.11";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FNA3D";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-bc9UhGJxPrBkvLORMEsDfG7XB2QYNtX7e6eYGws7lxI=";
+    hash = "sha256-xnziEeolRGqH1h4nfHzIaMqcqxMmRYTj350cwjghvsY=";
   };
 
   cmakeFlags = [
