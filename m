From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fypp: fix license
Date: Sat, 19 Sep 2026 09:45:07 +0000
Message-ID: <564860.patch.93dcee0d8632@nixpkgs.nixlore.dev>
In-Reply-To: <564860@nixpkgs.nixlore.dev>
References: <564860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564860/commits/93dcee0d8632f212cc940411eaa300e750dba9e1
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/fy/fypp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fy/fypp/package.nix b/pkgs/by-name/fy/fypp/package.nix
index fc6ac1e2e90b..e9a3484c21fb 100644
--- a/pkgs/by-name/fy/fypp/package.nix
+++ b/pkgs/by-name/fy/fypp/package.nix
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Python powered Fortran preprocessor";
     mainProgram = "fypp";
     homepage = "https://github.com/aradi/fypp";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.sheepforce ];
   };
 })
