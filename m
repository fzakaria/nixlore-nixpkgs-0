From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplescreenrecorder: 0.4.4-unstable-2026-05-23 -> 0.4.4-unstable-2026-08-15
Date: Sat, 15 Aug 2026 03:47:21 +0000
Message-ID: <552875.patch.e0b64cd7e92a@nixpkgs.nixlore.dev>
In-Reply-To: <552875@nixpkgs.nixlore.dev>
References: <552875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552875/commits/e0b64cd7e92ab6619429f296888fcc3fb031369b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplescreenrecorder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simplescreenrecorder/package.nix b/pkgs/by-name/si/simplescreenrecorder/package.nix
index be8539bffd13..9cc2dce6c3e1 100644
--- a/pkgs/by-name/si/simplescreenrecorder/package.nix
+++ b/pkgs/by-name/si/simplescreenrecorder/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation {
   pname = "simplescreenrecorder";
-  version = "0.4.4-unstable-2026-05-23";
+  version = "0.4.4-unstable-2026-08-15";
 
   src = fetchFromGitHub {
     owner = "MaartenBaert";
     repo = "ssr";
-    rev = "ad99c7e855794888101aea2f119cdab1d4aa3073";
-    hash = "sha256-Slfte4K1VEUWIWFp7D49SRNEMZY+VVHTWzf966MUR4E=";
+    rev = "e73e07664121ac30836872bca76194c6570e04c8";
+    hash = "sha256-2uO1bVLJ3w9tN69pgFUTh9upY6cf3ABLdkDSgWnOcJs=";
   };
 
   cmakeFlags = [
