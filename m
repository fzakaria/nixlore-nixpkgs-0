From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] musicfree-desktop: pin electron version
Date: Fri, 21 Aug 2026 15:00:39 +0000
Message-ID: <555088.patch.13bfc72a73cf@nixpkgs.nixlore.dev>
In-Reply-To: <555088@nixpkgs.nixlore.dev>
References: <555088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555088/commits/13bfc72a73cfe542bfa921f4499660438f6af68c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4749ee3c380563fd8fa8b4d5507deebe74ba3be)
---
 pkgs/by-name/mu/musicfree-desktop/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/musicfree-desktop/package.nix b/pkgs/by-name/mu/musicfree-desktop/package.nix
index 75bf577a242c..e0790b4bf62e 100644
--- a/pkgs/by-name/mu/musicfree-desktop/package.nix
+++ b/pkgs/by-name/mu/musicfree-desktop/package.nix
@@ -7,7 +7,7 @@
   copyDesktopItems,
   makeWrapper,
   nix-update-script,
-  electron,
+  electron_41,
   python3,
   nodejs,
   vips,
@@ -16,7 +16,9 @@
   xcodebuild,
   zip,
 }:
-
+let
+  electron = electron_41;
+in
 buildNpmPackage (finalAttrs: {
   pname = "musicfree-desktop";
   version = "0.0.8";
