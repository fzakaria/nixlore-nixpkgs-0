From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.glyphslib: add jopejoe1 as maintainer
Date: Sat, 31 Oct 2026 02:07:07 +0000
Message-ID: <581229.patch.323e2b5a66fd@nixpkgs.nixlore.dev>
In-Reply-To: <581229@nixpkgs.nixlore.dev>
References: <581229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581229/commits/323e2b5a66fd51651ddd348f82b69aa5985e61f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glyphslib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/glyphslib/default.nix b/pkgs/development/python-modules/glyphslib/default.nix
index dd90c1bbd47b..27b0ff1daa15 100644
--- a/pkgs/development/python-modules/glyphslib/default.nix
+++ b/pkgs/development/python-modules/glyphslib/default.nix
@@ -51,6 +51,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/googlefonts/glyphsLib";
     changelog = "https://github.com/googlefonts/glyphsLib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jopejoe1 ];
   };
 })
