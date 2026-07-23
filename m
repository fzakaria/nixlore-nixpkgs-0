From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nxv: add jamesbrink as maintainer
Date: Thu, 23 Jul 2026 15:04:49 +0000
Message-ID: <544893.patch.e4046f4b02ff@nixpkgs.nixlore.dev>
In-Reply-To: <544893@nixpkgs.nixlore.dev>
References: <544893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544893/commits/e4046f4b02ff40d059d0d26b1856d9ba67c9d6ec
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index e4c03e90106f..af4ed4d0ad6e 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -38,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://nxv.urandom.io";
     changelog = "https://github.com/utensils/nxv/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yiyu ];
+    maintainers = with lib.maintainers; [
+      yiyu
+      jamesbrink
+    ];
     mainProgram = "nxv";
   };
 })
