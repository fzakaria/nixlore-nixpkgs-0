From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factoriolab: 4.16.5 -> 4.16.11
Date: Mon, 30 Nov 2026 20:41:46 +0000
Message-ID: <595787.patch.efb7ecee27ce@nixpkgs.nixlore.dev>
In-Reply-To: <595787@nixpkgs.nixlore.dev>
References: <595787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595787/commits/efb7ecee27cebad57ff792b52fadb9098b2ba0d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factoriolab/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
index 30fad3aafff0..7aed48894ff0 100644
--- a/pkgs/by-name/fa/factoriolab/package.nix
+++ b/pkgs/by-name/fa/factoriolab/package.nix
@@ -9,13 +9,13 @@
 }:
 buildNpmPackage rec {
   pname = "factoriolab";
-  version = "4.16.5";
+  version = "4.16.11";
 
   src = fetchFromGitHub {
     owner = "factoriolab";
     repo = "factoriolab";
     tag = "v${version}";
-    hash = "sha256-Xn3qOLIlts6O6pkwOILvaNYMzG55Sv8WAG2LSAqB3ok=";
+    hash = "sha256-MAAHkotob7iJprflI3XvV7v9b6MTbVzA7TYGBBAdQP8=";
     fetchLFS = true;
   };
   nativeBuildInputs = [
