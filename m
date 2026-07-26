From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] musicfree-desktop: pin electron version
Date: Sun, 26 Jul 2026 14:23:00 +0000
Message-ID: <545971.patch.a4749ee3c380@nixpkgs.nixlore.dev>
In-Reply-To: <545971@nixpkgs.nixlore.dev>
References: <545971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545971/commits/a4749ee3c380563fd8fa8b4d5507deebe74ba3be
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
