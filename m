From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: explicitly add darwin to platforms
Date: Fri, 03 Oct 2025 10:41:45 +0000
Message-ID: <448198.patch.a64d8c06b4d0@nixpkgs.nixlore.dev>
In-Reply-To: <448198@nixpkgs.nixlore.dev>
References: <448198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448198/commits/a64d8c06b4d0d6ff3d5a5dc29ee56d7df0dde32f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65dd3d27fbc8bbedf2bc1fcdc885653dd0cf6810)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 37ce778a7803..6d302b251e2d 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -237,6 +237,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       fugi
     ];
-    inherit (electron.meta) platforms;
+    platforms = electron.meta.platforms ++ lib.platforms.darwin;
   };
 })
