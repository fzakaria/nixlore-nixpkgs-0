From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] solidtime-desktop: pin electron version
Date: Fri, 21 Aug 2026 15:00:38 +0000
Message-ID: <555088.patch.e84de89161d8@nixpkgs.nixlore.dev>
In-Reply-To: <555088@nixpkgs.nixlore.dev>
References: <555088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555088/commits/e84de89161d8b6687546be21b2799728349a542d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f058b2fb01364174ca84930ec9ee46542cf3e799)
---
 pkgs/by-name/so/solidtime-desktop/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
index 4ffd10268282..17af753623a6 100644
--- a/pkgs/by-name/so/solidtime-desktop/package.nix
+++ b/pkgs/by-name/so/solidtime-desktop/package.nix
@@ -5,11 +5,13 @@
   fetchFromGitHub,
   copyDesktopItems,
   makeDesktopItem,
-  electron,
+  electron_41,
   xcodebuild,
   desktopToDarwinBundle,
 }:
-
+let
+  electron = electron_41;
+in
 buildNpmPackage (finalAttrs: {
   pname = "solidtime-desktop";
   version = "0.2.7";
