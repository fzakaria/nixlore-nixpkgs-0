From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opl3bankeditor: 1.5.1-unstable-2026-07-24 -> 1.5.1-unstable-2026-08-28
Date: Sat, 29 Aug 2026 01:35:22 +0000
Message-ID: <557574.patch.6af789534b28@nixpkgs.nixlore.dev>
In-Reply-To: <557574@nixpkgs.nixlore.dev>
References: <557574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557574/commits/6af789534b28f2992bccd8f9ae21f940cbc762b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index c27a85b3f6e6..0d82c3780ee1 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opl3bankeditor";
-  version = "1.5.1-unstable-2026-07-24";
+  version = "1.5.1-unstable-2026-08-28";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opl3bankeditor";
-    rev = "fffdea2936b0c4b45a601443e08dda9721e09a3d";
+    rev = "3b21f1fedf5add6a8fb7aba9f67c44d60ef7dd4f";
     fetchSubmodules = true;
-    hash = "sha256-uGPFGn/HLRjxW0x+Q63z6Rrgfb8iH6DAsSFpuOUpzto=";
+    hash = "sha256-/Lavsg2eVHJ3SSdvb2Vq5co5DYmsYKM6cBgcPK8MPKM=";
   };
 
   nativeBuildInputs = [
