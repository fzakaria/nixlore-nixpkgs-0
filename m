From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-01-08 -> 0-unstable-2026-01-09
Date: Mon, 12 Jan 2026 18:51:05 +0000
Message-ID: <479447.patch.5cca7233c9bb@nixpkgs.nixlore.dev>
In-Reply-To: <479447@nixpkgs.nixlore.dev>
References: <479447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479447/commits/5cca7233c9bbc8842984bccd3dbfadd445cf2873
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 14beafaf0070..34ee0d635bbf 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wezterm";
-  version = "0-unstable-2026-01-08";
+  version = "0-unstable-2026-01-09";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "3715c8744def1e9bedb038e5ace1d5dfb76e8d3b";
+    rev = "6e02c91e6b4f14d8df81d2819807212807cc5d5f";
     fetchSubmodules = true;
-    hash = "sha256-RMUoYt6i4rIS0S2qOSv+7nlt8jzbIA5y10P01QjKi0I=";
+    hash = "sha256-5KGSAhblAyBT1ppMaGlI94wMGl4/NpLHK7VFMYF+FV4=";
   };
 
   postPatch = ''
