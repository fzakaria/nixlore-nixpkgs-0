From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaccess: add maintainer luochen1990
Date: Thu, 22 Oct 2026 15:44:46 +0000
Message-ID: <577431.patch.9cbea1620738@nixpkgs.nixlore.dev>
In-Reply-To: <577431@nixpkgs.nixlore.dev>
References: <577431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577431/commits/9cbea1620738bc946bf2217dc6ef915f1cdd839c
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GLM-5.3)
---
 pkgs/by-name/go/goaccess/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goaccess/package.nix b/pkgs/by-name/go/goaccess/package.nix
index 31b9c50920a3..0fe33d4014c2 100644
--- a/pkgs/by-name/go/goaccess/package.nix
+++ b/pkgs/by-name/go/goaccess/package.nix
@@ -47,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://goaccess.io";
     changelog = "https://github.com/allinurl/goaccess/raw/v${finalAttrs.version}/ChangeLog";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ederoyd46 ];
+    maintainers = with lib.maintainers; [
+      ederoyd46
+      luochen1990
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "goaccess";
   };
