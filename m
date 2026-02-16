From: "Daniel Rebelo de Oliveira" <drdo@drdo.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redu: add drdo as maintainer
Date: Mon, 16 Feb 2026 20:22:32 +0000
Message-ID: <491141.patch.bd500b436245@nixpkgs.nixlore.dev>
In-Reply-To: <491141@nixpkgs.nixlore.dev>
References: <491141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491141/commits/bd500b436245367f26882b2ddd4c014968c6a876
X-GitHub-Login: drdo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redu/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redu/package.nix b/pkgs/by-name/re/redu/package.nix
index a9b1b6829265..d4805003e902 100644
--- a/pkgs/by-name/re/redu/package.nix
+++ b/pkgs/by-name/re/redu/package.nix
@@ -28,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/drdo/redu";
     changelog = "https://github.com/drdo/redu/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ alexfmpe ];
+    maintainers = with lib.maintainers; [
+      alexfmpe
+      drdo
+    ];
     mainProgram = "redu";
   };
 })
