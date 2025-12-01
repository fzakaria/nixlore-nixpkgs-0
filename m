From: "Galen Huntington" <galen.huntington@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xv: 6.04 -> 6.1.0
Date: Mon, 01 Dec 2025 03:13:07 +0000
Message-ID: <466720.patch.852aac6fe2ea@nixpkgs.nixlore.dev>
In-Reply-To: <466720@nixpkgs.nixlore.dev>
References: <466720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466720/commits/852aac6fe2ea20ad4afff8afb216114ac2130c8f
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xv/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xv/package.nix b/pkgs/by-name/xv/xv/package.nix
index a88e1e764391..a0c78180e6aa 100644
--- a/pkgs/by-name/xv/xv/package.nix
+++ b/pkgs/by-name/xv/xv/package.nix
@@ -10,17 +10,18 @@
   libjpeg,
   jasper,
   libxrandr,
+  libexif,
 }:
 
 stdenv.mkDerivation rec {
   pname = "xv";
-  version = "6.0.4";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "jasper-software";
     repo = "xv";
     rev = "v${version}";
-    sha256 = "sha256-5bhLMGdj7HJOsSOFjNO5s3wDA9XbPTwG+g7OSrKMMXk=";
+    sha256 = "sha256-bq9xEGQRzWZ3/Unu49q6EW9/XSCgpalyXn4l4Mg255g=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -33,6 +34,7 @@ stdenv.mkDerivation rec {
     libjpeg
     jasper
     libxrandr
+    libexif
   ];
 
   meta = {
