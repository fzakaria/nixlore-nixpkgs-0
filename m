From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-01-17 -> 0-unstable-2026-03-31
Date: Mon, 06 Apr 2026 15:15:20 +0000
Message-ID: <507294.patch.4f2617472f7b@nixpkgs.nixlore.dev>
In-Reply-To: <507294@nixpkgs.nixlore.dev>
References: <507294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507294/commits/4f2617472f7b15275a5daf7ed1f235acda5e50fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 7b7a27b4c3e3..23f5f5400e65 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-01-17";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "05343b387085842b434d267f91b6b0ec157e4331";
+    rev = "577474d89ee61aef4a48145cdec82a638d874751";
     fetchSubmodules = true;
-    hash = "sha256-V6WvkNZryYofarsyfcmsuvtpNJ/c3O+DmOKNvoYPbmA=";
+    hash = "sha256-LNQJAYILUZ9LZ4E4soh7tr5Zy+rntHz1Gd66lyPPkdk=";
   };
 
   postPatch = ''
