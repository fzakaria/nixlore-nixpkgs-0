From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k40-whisperer: 0.68 -> 0.71
Date: Mon, 20 Oct 2025 12:41:42 +0000
Message-ID: <453849.patch.2ad4c129cdc1@nixpkgs.nixlore.dev>
In-Reply-To: <453849@nixpkgs.nixlore.dev>
References: <453849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453849/commits/2ad4c129cdc1a3cfa94c7d1ad703d32331bb0299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k4/k40-whisperer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/k4/k40-whisperer/package.nix b/pkgs/by-name/k4/k40-whisperer/package.nix
index 8155c61346d9..1c8337eb5c62 100644
--- a/pkgs/by-name/k4/k40-whisperer/package.nix
+++ b/pkgs/by-name/k4/k40-whisperer/package.nix
@@ -28,12 +28,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "k40-whisperer";
-  version = "0.68";
+  version = "0.71";
 
   src = fetchzip {
     url = "https://www.scorchworks.com/K40whisperer/K40_Whisperer-${finalAttrs.version}_src.zip";
     stripRoot = true;
-    sha256 = "sha256-Pc6iqBQUoI0dsrf+2dA1ZbxX+4Eks/lVgMGC4SR+oFI=";
+    sha256 = "sha256-Xj+o1Mo1e6Sp/DlY3QSo0h8sldn4Rt47JqYHEqzgZAY=";
   };
 
   nativeBuildInputs = [
