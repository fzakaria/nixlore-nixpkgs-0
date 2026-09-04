From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate-utils: 1.28.1 -> 1.28.3
Date: Fri, 04 Sep 2026 14:26:14 +0000
Message-ID: <559908.patch.ad8b523f9b16@nixpkgs.nixlore.dev>
In-Reply-To: <559908@nixpkgs.nixlore.dev>
References: <559908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559908/commits/ad8b523f9b161b688811184c93ea6edc2395fc3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-utils/package.nix b/pkgs/by-name/ma/mate-utils/package.nix
index 53a4f62c9cdc..54442e7ad4bc 100644
--- a/pkgs/by-name/ma/mate-utils/package.nix
+++ b/pkgs/by-name/ma/mate-utils/package.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mate-utils";
-  version = "1.28.1";
+  version = "1.28.3";
   outputs = [
     "out"
     "man"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "mate-utils";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-0G25g4vpfufbvUYjCRJVBv9r5t/gnkDzWGKTf8N5MFQ=";
+    hash = "sha256-3MeR6Fm2w+AY9PHVTd5FoTygNGBLgFYFWoTBeKYEHA8=";
   };
 
   nativeBuildInputs = [
