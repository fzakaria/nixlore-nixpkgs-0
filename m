From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbovnc: 3.2 -> 3.2.1
Date: Wed, 08 Oct 2025 06:50:09 +0000
Message-ID: <449788.patch.f73754ad2f3e@nixpkgs.nixlore.dev>
In-Reply-To: <449788@nixpkgs.nixlore.dev>
References: <449788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449788/commits/f73754ad2f3e2cf3f6fc3cb10f2df225a7b4a06c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/turbovnc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 0444488eb1b6..b12bec21ab26 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -31,19 +31,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "turbovnc";
-  version = "3.2";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "TurboVNC";
     repo = "turbovnc";
     rev = finalAttrs.version;
-    hash = "sha256-CMJdUG4Dd7pbtr/KXq0hV+zR5i+L/y610O+SWJTR/zQ=";
+    hash = "sha256-J+J4QRf21QLScgtwwSZCXoy0+6bwZFeXm4k4zk0h5Rs=";
   };
 
   # Notes:
   # * SSH support does not require `openssh` on PATH, because turbovnc
   #   uses a built-in SSH client ("JSch fork"), as commented on e.g.:
-  #   https://github.com/TurboVNC/turbovnc/releases/tag/3.2beta1
+  #   https://github.com/TurboVNC/turbovnc/releases/tag/3.2.1beta1
   #
   # TODO:
   # * Build outputs that are unclear:
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     # use system libs
     # TurboVNC >= 3.1.4 no longer needs overrides to use system libraries
     # instead of bundling them, see
-    # https://github.com/TurboVNC/turbovnc/releases/tag/3.2beta1:
+    # https://github.com/TurboVNC/turbovnc/releases/tag/3.2.1beta1:
     # >  The TVNC_SYSTEMLIBS and TVNC_SYSTEMX11 CMake variables have been removed,
     # > and the build system now behaves as if those variables are always on.
     # > A new CMake variable (TVNC_ZLIBNG) can be used on x86 platforms
