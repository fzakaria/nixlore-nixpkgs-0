From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-10-26 -> 0-unstable-2026-11-08
Date: Sun, 08 Nov 2026 22:02:50 +0000
Message-ID: <585139.patch.d27a27613ac1@nixpkgs.nixlore.dev>
In-Reply-To: <585139@nixpkgs.nixlore.dev>
References: <585139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585139/commits/d27a27613ac1470c65e1b8531b4a385f5362c13c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 775ff5057a74..8f38307cce22 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -33,14 +33,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "e68a8ec27727fbbda15e07f0a0737cd5e16481f6";
+    rev = "458a100c1bf4134d36cb5c42dd90e4c8266d9e1a";
     fetchSubmodules = true;
-    hash = "sha256-PV7jhhNleXPHu9aigHQT4lRTOl5uIR8eI8sFaNwlXQY=";
+    hash = "sha256-mi+KIahT+w8itvt0Q6uY2Oc0dHAfYio/WV1cJMXSAoE=";
   };
 
   postPatch = ''
