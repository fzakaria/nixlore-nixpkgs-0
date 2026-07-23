From: =?utf-8?q?Daniel_Ram=C3=ADrez?= <wamirez@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3d: update homepage URL
Date: Thu, 23 Jul 2026 17:21:23 +0000
Message-ID: <544935.patch.1443f9b17c93@nixpkgs.nixlore.dev>
In-Reply-To: <544935@nixpkgs.nixlore.dev>
References: <544935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544935/commits/1443f9b17c93f3e6e669ad24c84a9a61e27b7bae
X-GitHub-Login: wamirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://f3d-app.github.io/f3d (404) -> https://f3d.app
---
 pkgs/by-name/f3/f3d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 6a9411366128..b11b24646f65 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Fast and minimalist 3D viewer using VTK";
-    homepage = "https://f3d-app.github.io/f3d";
+    homepage = "https://f3d.app";
     changelog = "https://github.com/f3d-app/f3d/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
