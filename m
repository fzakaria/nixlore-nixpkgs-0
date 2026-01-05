From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] tkgl: add alejo7797 to maintainers
Date: Mon, 05 Jan 2026 23:19:01 +0000
Message-ID: <477313.patch.0983642659d1@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/0983642659d1258292362babde064530f9e71f4d
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkgl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
index ba5497bf588e..efdcb54d0c79 100644
--- a/pkgs/by-name/tk/tkgl/package.nix
+++ b/pkgs/by-name/tk/tkgl/package.nix
@@ -46,6 +46,9 @@ tcl.mkTclDerivation {
     description = "OpenGL drawing surface for Tk 8 and 9";
     homepage = "https://github.com/3-manifolds/TkGL";
     license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [ noiioiu ];
+    maintainers = with lib.maintainers; [
+      noiioiu
+      alejo7797
+    ];
   };
 }
