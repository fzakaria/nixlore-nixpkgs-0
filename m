From: "ilkecan" <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] overskride: add ilkecan to maintainers
Date: Sun, 01 Feb 2026 16:26:15 +0000
Message-ID: <485963.patch.26d2cb0889aa@nixpkgs.nixlore.dev>
In-Reply-To: <485963@nixpkgs.nixlore.dev>
References: <485963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485963/commits/26d2cb0889aa6427b9d542d20ca7f4c7d91db32f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overskride/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
index 144261b4d124..8dc3d1c67e52 100644
--- a/pkgs/by-name/ov/overskride/package.nix
+++ b/pkgs/by-name/ov/overskride/package.nix
@@ -72,7 +72,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/kaii-lb/overskride/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     mainProgram = "overskride";
-    maintainers = with lib.maintainers; [ mrcjkb ];
+    maintainers = with lib.maintainers; [
+      mrcjkb
+      ilkecan
+    ];
     platforms = lib.platforms.linux;
   };
 })
