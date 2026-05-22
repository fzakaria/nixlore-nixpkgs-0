From: "Thomas Murphy" <tjmurphy1201@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googleearth-pro: 7.3.6.10201 -> 7.3.7.1155
Date: Fri, 22 May 2026 01:30:42 +0000
Message-ID: <522877.patch.9882a4e3c715@nixpkgs.nixlore.dev>
In-Reply-To: <522877@nixpkgs.nixlore.dev>
References: <522877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522877/commits/9882a4e3c715ef2e2ee52f570514e3cfaaf2e456
X-GitHub-Login: thomasmurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googleearth-pro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
index d5907528d408..f2cc60a9e9d7 100644
--- a/pkgs/by-name/go/googleearth-pro/package.nix
+++ b/pkgs/by-name/go/googleearth-pro/package.nix
@@ -40,11 +40,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "googleearth-pro";
-  version = "7.3.6.10201";
+  version = "7.3.7.1155";
 
   src = fetchurl {
     url = "https://dl.google.com/linux/earth/deb/pool/main/g/google-earth-pro-stable/google-earth-pro-stable_${version}-r0_${arch}.deb";
-    sha256 = "sha256-LqkXOSfE52+7x+Y0DBjYzvVKO0meytLNHuS/ia88FbI=";
+    sha256 = "sha256-lWFGpO4fCywxK/najHzFQoftfCEFiYX/31nloJSzCyM=";
   };
 
   nativeBuildInputs = [
