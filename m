From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbovnc: 3.3.1 -> 3.3.2
Date: Sun, 22 Nov 2026 21:18:14 +0000
Message-ID: <591857.patch.2618db5a8789@nixpkgs.nixlore.dev>
In-Reply-To: <591857@nixpkgs.nixlore.dev>
References: <591857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591857/commits/2618db5a87898af9631fbed9e18e6dfe2c7cdc6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbovnc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tu/turbovnc/package.nix b/pkgs/by-name/tu/turbovnc/package.nix
index 3bcfae0a6e1a..6db5e394453e 100644
--- a/pkgs/by-name/tu/turbovnc/package.nix
+++ b/pkgs/by-name/tu/turbovnc/package.nix
@@ -46,19 +46,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "turbovnc";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "TurboVNC";
     repo = "turbovnc";
     rev = finalAttrs.version;
-    hash = "sha256-Z8VqV2gckTCJrHxrjVMKB/MqH9LvM7lST8QeYTKm4aA=";
+    hash = "sha256-NaQwupgCNTIAyIoxCFjJu8QZIp3UynybCYyiBEIPj2s=";
   };
 
   # Notes:
   # * SSH support does not require `openssh` on PATH, because turbovnc
   #   uses a built-in SSH client ("JSch fork"), as commented on e.g.:
-  #   https://github.com/TurboVNC/turbovnc/releases/tag/3.3.1
+  #   https://github.com/TurboVNC/turbovnc/releases/tag/3.3.2
   #
   # TODO:
   # * Build outputs that are unclear:
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     # use system libs
     # TurboVNC >= 3.1.4 no longer needs overrides to use system libraries
     # instead of bundling them, see
-    # https://github.com/TurboVNC/turbovnc/releases/tag/3.3.1:
+    # https://github.com/TurboVNC/turbovnc/releases/tag/3.3.2:
     # >  The TVNC_SYSTEMLIBS and TVNC_SYSTEMX11 CMake variables have been removed,
     # > and the build system now behaves as if those variables are always on.
     # > A new CMake variable (TVNC_ZLIBNG) can be used on x86 platforms
