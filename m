From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] librechat: add maintainer gepbird
Date: Tue, 31 Mar 2026 14:10:21 +0000
Message-ID: <505363.patch.5ac8393f9075@nixpkgs.nixlore.dev>
In-Reply-To: <505363@nixpkgs.nixlore.dev>
References: <505363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505363/commits/5ac8393f90750556e077edc59df236cfe3cf0ec9
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58002df66d70afab3b0cf98bbe1a3b2c09902543)
---
 pkgs/by-name/li/librechat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index 94c1ecc94422..24a42df75142 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -84,7 +84,10 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/danny-avila/LibreChat";
     changelog = "https://www.librechat.ai/changelog/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ niklaskorz ];
+    maintainers = with lib.maintainers; [
+      gepbird
+      niklaskorz
+    ];
     mainProgram = "librechat-server";
   };
 })
