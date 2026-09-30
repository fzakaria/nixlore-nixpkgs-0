From: "Huayu Zhang" <zhanghuayu.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zashboard: add levihuayuzhang as maintainer
Date: Wed, 30 Sep 2026 12:45:53 +0000
Message-ID: <568650.patch.5baaf4a956f3@nixpkgs.nixlore.dev>
In-Reply-To: <568650@nixpkgs.nixlore.dev>
References: <568650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568650/commits/5baaf4a956f3f90bf28c720858b2235a0fa9f07a
X-GitHub-Login: levihuayuzhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Huayu Zhang <zhanghuayu.dev@gmail.com>
---
 pkgs/by-name/za/zashboard/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
index ed8550592dac..3dcc291110a9 100644
--- a/pkgs/by-name/za/zashboard/package.nix
+++ b/pkgs/by-name/za/zashboard/package.nix
@@ -54,6 +54,9 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/Zephyruso/zashboard";
     changelog = "https://github.com/Zephyruso/zashboard/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chillcicada ];
+    maintainers = with lib.maintainers; [
+      chillcicada
+      levihuayuzhang
+    ];
   };
 })
