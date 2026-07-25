From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opl3bankeditor: 1.5.1-unstable-2026-06-06 -> 1.5.1-unstable-2026-07-24
Date: Sat, 25 Jul 2026 19:13:14 +0000
Message-ID: <545715.patch.28466c8f2766@nixpkgs.nixlore.dev>
In-Reply-To: <545715@nixpkgs.nixlore.dev>
References: <545715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545715/commits/28466c8f2766f1fb415ef12df34c9ef207e2cdb1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opl3bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
index 76c641788803..c27a85b3f6e6 100644
--- a/pkgs/by-name/op/opl3bankeditor/package.nix
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opl3bankeditor";
-  version = "1.5.1-unstable-2026-06-06";
+  version = "1.5.1-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opl3bankeditor";
-    rev = "992008e2edbaabcd8809df6be6bc91925597f1a9";
+    rev = "fffdea2936b0c4b45a601443e08dda9721e09a3d";
     fetchSubmodules = true;
-    hash = "sha256-D/WlF4Em5hXavXm85Zx2q9EmG6o61wzzmI0Umf5JqGA=";
+    hash = "sha256-uGPFGn/HLRjxW0x+Q63z6Rrgfb8iH6DAsSFpuOUpzto=";
   };
 
   nativeBuildInputs = [
