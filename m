From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perfplot: fix license
Date: Sun, 04 Oct 2026 14:37:55 +0000
Message-ID: <570168.patch.73cdb63d2413@nixpkgs.nixlore.dev>
In-Reply-To: <570168@nixpkgs.nixlore.dev>
References: <570168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570168/commits/73cdb63d2413d1cf9262e70bdcb76c19d7ab9072
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/perfplot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/perfplot/default.nix b/pkgs/development/python-modules/perfplot/default.nix
index 30c2bb1dc70f..cf60da1cdb49 100644
--- a/pkgs/development/python-modules/perfplot/default.nix
+++ b/pkgs/development/python-modules/perfplot/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     description = "Performance plots for Python code snippets";
     homepage = "https://github.com/nschloe/perfplot";
     changelog = "https://github.com/nschloe/perfplot/releases/tag/v${version}";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
