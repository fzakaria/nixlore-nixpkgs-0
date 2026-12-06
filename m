From: "vitalii" <it-finally@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taskopen: add ember5222 to maintainers
Date: Sun, 06 Dec 2026 18:25:17 +0000
Message-ID: <598406.patch.4c9f9d5d02f3@nixpkgs.nixlore.dev>
In-Reply-To: <598406@nixpkgs.nixlore.dev>
References: <598406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598406/commits/4c9f9d5d02f36cac92eac206d5aec5d9924f2fe1
X-GitHub-Login: ember5222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskopen/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taskopen/package.nix b/pkgs/by-name/ta/taskopen/package.nix
index c997243311d3..2c74ff28ab53 100644
--- a/pkgs/by-name/ta/taskopen/package.nix
+++ b/pkgs/by-name/ta/taskopen/package.nix
@@ -38,6 +38,9 @@ buildNimPackage (finalAttrs: {
     homepage = "https://github.com/ValiValpas/taskopen";
     platforms = lib.platforms.all;
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.winpat ];
+    maintainers = [
+      lib.maintainers.winpat
+      lib.maintainers.ember5222
+    ];
   };
 })
