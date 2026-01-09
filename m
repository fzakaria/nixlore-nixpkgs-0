From: "Ricardo Cruz" <ricardo.pdm.cruz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exodus: 25.28.4 -> 26.1.5
Date: Fri, 09 Jan 2026 18:44:51 +0000
Message-ID: <478488.patch.fe247124a38b@nixpkgs.nixlore.dev>
In-Reply-To: <478488@nixpkgs.nixlore.dev>
References: <478488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478488/commits/fe247124a38be45fc3b265a373fbee25bcd01e5b
X-GitHub-Login: rpmcruz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exodus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index cf299cea789b..1d5a4b4e9963 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -28,12 +28,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exodus";
-  version = "25.28.4";
+  version = "26.1.5";
 
   src = requireFile {
     name = "exodus-linux-x64-${finalAttrs.version}.zip";
     url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
-    hash = "sha256-AGeFsMHSywC32iaIGI9/VY2YC3gR5bHu33rOWJlyFFM=";
+    hash = "sha256-BClWuL4dTc1lESyEXuDtpGp1K/AxICbpQIaWYLrme1M=";
   };
 
   nativeBuildInputs = [ unzip ];
