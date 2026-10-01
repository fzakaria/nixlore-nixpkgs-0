From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openimageio: 3.1.17.0 -> 3.1.18.1
Date: Thu, 01 Oct 2026 15:36:00 +0000
Message-ID: <569058.patch.1801b71dd1d2@nixpkgs.nixlore.dev>
In-Reply-To: <569058@nixpkgs.nixlore.dev>
References: <569058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569058/commits/1801b71dd1d2b500f53611d8d20c60d6725c8224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimageio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index 8a4a4c8dde5a..d8acab820ad9 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openimageio";
-  version = "3.1.17.0";
+  version = "3.1.18.1";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "OpenImageIO";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wubIGLrp3FdYEWc61EyAV6lzG+HmOja/XTvqNgi8jMo=";
+    hash = "sha256-zFi1ZuBvlv1Fs0q/qJHELrWXlmCwhi9NlHf1+AlNa7c=";
   };
 
   outputs = [
