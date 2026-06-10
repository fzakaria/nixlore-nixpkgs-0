From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.manuel: add changelog
Date: Wed, 10 Jun 2026 19:27:09 +0000
Message-ID: <530486.patch.1f2644b804f7@nixpkgs.nixlore.dev>
In-Reply-To: <530486@nixpkgs.nixlore.dev>
References: <530486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530486/commits/1f2644b804f7eb903f73d453614579c7028d44e7
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manuel/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/manuel/default.nix b/pkgs/development/python-modules/manuel/default.nix
index 45b4f6aa2f51..ba30e924dc93 100644
--- a/pkgs/development/python-modules/manuel/default.nix
+++ b/pkgs/development/python-modules/manuel/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Documentation builder";
     homepage = "https://pypi.org/project/manuel/";
+    changelog = "https://github.com/benji-york/manuel/blob/${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.zpl20;
   };
 })
