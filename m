From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.update-copyright: disambiguate license
Date: Sun, 07 Jun 2026 21:12:54 +0000
Message-ID: <529259.patch.6f0d21181462@nixpkgs.nixlore.dev>
In-Reply-To: <529259@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259/commits/6f0d211814621ee784aab8da94331772c731ad16
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/update-copyright/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
index 8712d5494d7b..74f988e4cba8 100644
--- a/pkgs/development/python-modules/update-copyright/default.nix
+++ b/pkgs/development/python-modules/update-copyright/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage (finalAttrs: {
     description = "Automatic copyright update tool";
     mainProgram = "update-copyright.py";
     homepage = "http://blog.tremily.us/posts/update-copyright";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
   };
 })
