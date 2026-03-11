From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-ly: add yiyu as maintainer
Date: Wed, 11 Mar 2026 06:24:51 +0000
Message-ID: <498736.patch.90e4e9a25bea@nixpkgs.nixlore.dev>
In-Reply-To: <498736@nixpkgs.nixlore.dev>
References: <498736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498736/commits/90e4e9a25bea89b08bf2a65ff3f98a11be69f5bb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-ly/default.nix b/pkgs/development/python-modules/python-ly/default.nix
index 72b916d6b511..9ba70ff6d9e9 100644
--- a/pkgs/development/python-modules/python-ly/default.nix
+++ b/pkgs/development/python-modules/python-ly/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     '';
     homepage = "https://pypi.org/project/python-ly";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "ly";
   };
 })
