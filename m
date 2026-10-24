From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedbackd: 0.8.9 -> 0.8.10
Date: Sat, 24 Oct 2026 16:34:01 +0000
Message-ID: <578377.patch.a07423af45bf@nixpkgs.nixlore.dev>
In-Reply-To: <578377@nixpkgs.nixlore.dev>
References: <578377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578377/commits/a07423af45bfcd9d8eefb56c9b3f8877e20586d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedbackd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
index c7f33858bd52..de56edf47c12 100644
--- a/pkgs/by-name/fe/feedbackd/package.nix
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feedbackd";
-  version = "0.8.9";
+  version = "0.8.10";
 
   outputs = [
     "out"
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "feedbackd";
     repo = "feedbackd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4cbH5jzbLROs/FtbiktlyZPGPYiIo3wgqgOCzyzNzzs=";
+    hash = "sha256-PvLWeHi+fC3iLkhSHhhj9jbTo25ewu6MPfwmtjexbLs=";
   };
 
   postPatch = ''
