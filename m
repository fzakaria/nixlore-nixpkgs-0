From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathic: 1.5 -> 1.6
Date: Mon, 09 Nov 2026 21:47:02 +0000
Message-ID: <585716.patch.06899aca4756@nixpkgs.nixlore.dev>
In-Reply-To: <585716@nixpkgs.nixlore.dev>
References: <585716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585716/commits/06899aca47564a9b9501c2d6b3270fbee39d83e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mathic/package.nix b/pkgs/by-name/ma/mathic/package.nix
index e7996a77720d..f0d7d57abc1b 100644
--- a/pkgs/by-name/ma/mathic/package.nix
+++ b/pkgs/by-name/ma/mathic/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mathic";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "mathic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O/5fNnKiHTX/VV7ztFofRlRQZuoTmag3BNok7qFyffQ=";
+    hash = "sha256-YGmTvb/OuHdE7XtPafICazM41Wg/xMg/HZptxiX+iWQ=";
   };
 
   buildInputs = [
