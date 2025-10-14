From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] hw-probe: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:36 +0000
Message-ID: <452012.patch.45d28683f989@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/45d28683f98966b25b9798f3f38f7f69e8a037df
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 pkgs/tools/system/hw-probe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
index 6cddbaf022fd..238dc62bf872 100644
--- a/pkgs/tools/system/hw-probe/default.nix
+++ b/pkgs/tools/system/hw-probe/default.nix
@@ -26,7 +26,7 @@
   perl,
   smartmontools,
   usbutils,
-  v4l-utils,
+  libv4l,
   xz,
 
   # Conditionally recommended
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
         gnugrep
         curl
         gnutar
-        v4l-utils
+        libv4l
         xz
         kmod # (lsmod)
       ];
