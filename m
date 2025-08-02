From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/59] ludusavi: use Qt6 kdialog
Date: Sat, 02 Aug 2025 07:02:15 +0000
Message-ID: <430298.patch.5dc2dbdcb31f@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/5dc2dbdcb31f0eda259c884c3328783710da3fa9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5 is about to be dropped.
---
 pkgs/by-name/lu/ludusavi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 137b8bfe2d18..acc6dc154f3e 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -20,7 +20,7 @@
   vulkan-loader,
   wayland,
   zenity,
-  libsForQt5,
+  kdePackages,
   cairo,
   pango,
   atkmm,
@@ -111,7 +111,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         lib.makeBinPath [
           rclone
           zenity
-          libsForQt5.kdialog
+          kdePackages.kdialog
         ]
       } \
         "''${gappsWrapperArgs[@]}"
