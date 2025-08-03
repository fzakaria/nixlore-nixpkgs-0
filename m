From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.yt6801: 1.0.29-20240812 -> 1.0.30-20250430
Date: Sun, 03 Aug 2025 07:26:05 +0000
Message-ID: <430555.patch.7e71a614057a@nixpkgs.nixlore.dev>
In-Reply-To: <430555@nixpkgs.nixlore.dev>
References: <430555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430555/commits/7e71a614057a052791c625ffeb944e78c068f2cf
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/yt6801/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
index 465d43b17486..a7240b589603 100644
--- a/pkgs/os-specific/linux/yt6801/default.nix
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -12,7 +12,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yt6801";
-  version = "1.0.29-20240812";
+  version = "1.0.30-20250430";
 
   src =
     let
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     fetchzip {
       stripRoot = false;
       url = "https://www.motor-comm.com/Public/Uploads/uploadfile/files/${uploadDate}/yt6801-linux-driver-${versionName}.zip";
-      sha256 = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";
+      sha256 = "sha256-6HeU3bbTaKOCy3X+nMpC9/bBc+0c4Ip5TdG+LGUGTKk=";
     };
 
   nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kmod ];
