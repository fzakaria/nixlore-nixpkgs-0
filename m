From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-07-07 -> 0-unstable-2026-07-16
Date: Sun, 19 Jul 2026 01:04:26 +0000
Message-ID: <543378.patch.17a444725cb0@nixpkgs.nixlore.dev>
In-Reply-To: <543378@nixpkgs.nixlore.dev>
References: <543378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543378/commits/17a444725cb0ef9d84958c0e2e2b67e4d1f9314e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index c90f4cc04a70..418472023de9 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -28,14 +28,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-07-07";
+  version = "0-unstable-2026-07-16";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "fff02ca501c3b457f99b467a86061d2b150c51f2";
+    rev = "76b606ec597a3c0263fa60321548637451c0a547";
     fetchSubmodules = true;
-    hash = "sha256-q351PUvUy9jbqcAgQfkZqgrEuc4X/Y/H9N8b9+60mjY=";
+    hash = "sha256-FLU1R78C1xLPsJ1udBk9bW0BbVry4lGiC0kvPfMI66c=";
   };
 
   postPatch = ''
