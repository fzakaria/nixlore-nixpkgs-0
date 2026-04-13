From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fswatch: 1.18.3 -> 1.22.0
Date: Mon, 13 Apr 2026 01:22:00 +0000
Message-ID: <509430.patch.8ded43dbdea0@nixpkgs.nixlore.dev>
In-Reply-To: <509430@nixpkgs.nixlore.dev>
References: <509430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509430/commits/8ded43dbdea0a7c4ca5e05f12a6d86790bbd9299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fswatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fswatch/package.nix b/pkgs/by-name/fs/fswatch/package.nix
index 5a691c945a30..02da4ca135d5 100644
--- a/pkgs/by-name/fs/fswatch/package.nix
+++ b/pkgs/by-name/fs/fswatch/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fswatch";
-  version = "1.18.3";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "emcrisostomo";
     repo = "fswatch";
     rev = finalAttrs.version;
-    sha256 = "sha256-C/NHDhhRTQppu8xRWe9fy1+KIutyoRbkkabUtGlJ1fE=";
+    sha256 = "sha256-vzTegBbAgwscFuHbMKlXOmw6PuDRGeJiUciFxF55pKE=";
   };
 
   nativeBuildInputs = [
