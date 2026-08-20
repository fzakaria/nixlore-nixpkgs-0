From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rshim-user-space: 2.7.3 -> 2.8.5
Date: Thu, 20 Aug 2026 12:47:52 +0000
Message-ID: <554688.patch.9da05ef561b4@nixpkgs.nixlore.dev>
In-Reply-To: <554688@nixpkgs.nixlore.dev>
References: <554688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554688/commits/9da05ef561b44f46b4fd3582eff5df4c3694f6d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rshim-user-space/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rshim-user-space/package.nix b/pkgs/by-name/rs/rshim-user-space/package.nix
index a418316db3e0..4557b63d2197 100644
--- a/pkgs/by-name/rs/rshim-user-space/package.nix
+++ b/pkgs/by-name/rs/rshim-user-space/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rshim-user-space";
-  version = "2.7.3";
+  version = "2.8.5";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = "rshim-user-space";
     rev = "rshim-${finalAttrs.version}";
-    hash = "sha256-2Hu5ysjh38dBaGeZirke+qMb6jw+6sTh8qd4LPei5ms=";
+    hash = "sha256-Qd2dkMr0yG4S89oOyGweAAPcp1Jf+u8euE1l19q4wcQ=";
   };
 
   nativeBuildInputs = [
