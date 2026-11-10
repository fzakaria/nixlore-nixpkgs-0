From: =?utf-8?q?Yolo=E2=84=A2?= <66616587+Yolo-TM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] googleearth-pro: 7.3.7.1155 -> 7.3.7.1327
Date: Tue, 10 Nov 2026 14:31:20 +0000
Message-ID: <586151.patch.be18ae3f0d42@nixpkgs.nixlore.dev>
In-Reply-To: <586151@nixpkgs.nixlore.dev>
References: <586151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586151/commits/be18ae3f0d424110dfec8c06b5d77bc48ab8b181
X-GitHub-Login: Yolo-TM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update googleearth-pro version and sha256 checksum
---
 pkgs/by-name/go/googleearth-pro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
index f2cc60a9e9d7..c077b9e6347b 100644
--- a/pkgs/by-name/go/googleearth-pro/package.nix
+++ b/pkgs/by-name/go/googleearth-pro/package.nix
@@ -40,11 +40,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "googleearth-pro";
-  version = "7.3.7.1155";
+  version = "7.3.7.1327";
 
   src = fetchurl {
     url = "https://dl.google.com/linux/earth/deb/pool/main/g/google-earth-pro-stable/google-earth-pro-stable_${version}-r0_${arch}.deb";
-    sha256 = "sha256-lWFGpO4fCywxK/najHzFQoftfCEFiYX/31nloJSzCyM=";
+    sha256 = "sha256-ynVnHveF5hPQwkvu+RRCnAR+rEhkG3x5+8EbQv77C3o=";
   };
 
   nativeBuildInputs = [
