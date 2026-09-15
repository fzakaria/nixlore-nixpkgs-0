From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher-unwrapped: 11.1.0 -> 11.1.0-pre1
Date: Tue, 15 Sep 2026 08:44:46 +0000
Message-ID: <563514.patch.531fd83b3ba3@nixpkgs.nixlore.dev>
In-Reply-To: <563514@nixpkgs.nixlore.dev>
References: <563514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563514/commits/531fd83b3ba3f955f94ed75d4930df735891d2b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index 326dcb9a630f..d06117ac0687 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prismlauncher-unwrapped";
-  version = "11.1.0";
+  version = "11.1.0-pre1";
 
   src = fetchFromGitHub {
     owner = "PrismLauncher";
     repo = "PrismLauncher";
     tag = finalAttrs.version;
-    hash = "sha256-bt2ofUj4PXWKNmdACMpXtbVWdNz1aBOUTrPnOsM7NCA=";
+    hash = "sha256-n0vURvzsorFF48+EGqzgbWA2btBWzc9rMFiTqSfqiUg=";
   };
 
   postUnpack = ''
