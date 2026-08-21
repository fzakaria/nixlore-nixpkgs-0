From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] objfw: remove steeleduncan as maintainer
Date: Fri, 21 Aug 2026 13:09:24 +0000
Message-ID: <555058.patch.cadcd60ee4f5@nixpkgs.nixlore.dev>
In-Reply-To: <555058@nixpkgs.nixlore.dev>
References: <555058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555058/commits/cadcd60ee4f5fd1a66072eea63f42cb02d38c6d8
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 97a793af194b..a8e75f388765 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -45,7 +45,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     description = "Portable framework for the Objective-C language";
     homepage = "https://objfw.nil.im";
     license = lib.licenses.lgpl3;
-    maintainers = [ lib.maintainers.steeleduncan ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
