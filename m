From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rift-wm: add KristijanZic as maintainer
Date: Tue, 20 Oct 2026 08:53:00 +0000
Message-ID: <576297.patch.e71960d4446f@nixpkgs.nixlore.dev>
In-Reply-To: <576297@nixpkgs.nixlore.dev>
References: <576297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576297/commits/e71960d4446f8c0f9cab01c84e97c6d13b7e2ff4
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asked in discord vc, agreed to being a maintainer of this as they are "always testing stuff for rift".
---
 pkgs/by-name/ri/rift-wm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index 37719099484e..c08c97c5e3b5 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -32,7 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/acsandmann/rift";
     changelog = "https://github.com/acsandmann/rift/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ eveeifyeve ];
+    maintainers = with lib.maintainers; [
+      KristijanZic
+      eveeifyeve
+    ];
     mainProgram = "rift";
     platforms = lib.platforms.darwin;
   };
