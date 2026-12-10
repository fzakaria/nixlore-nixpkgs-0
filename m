From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fuse-emulator: add iedame to maintainers
Date: Thu, 10 Dec 2026 10:40:24 +0000
Message-ID: <600278.patch.489087a8f841@nixpkgs.nixlore.dev>
In-Reply-To: <600278@nixpkgs.nixlore.dev>
References: <600278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600278/commits/489087a8f84183aa860a790b06a7efd3e23b5c50
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fu/fuse-emulator/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index bbedbcd6fd3e..540aea4d2eab 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://fuse-emulator.sourceforge.net/";
     changelog = "https://sourceforge.net/p/fuse-emulator/fuse/ci/fuse-${finalAttrs.version}/tree/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.linux;
     mainProgram = "fuse";
   };
