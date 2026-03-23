From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] code-theme-converter: remove me from maintainers
Date: Mon, 23 Mar 2026 23:44:39 +0000
Message-ID: <502861.patch.a3b3288f54c5@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/a3b3288f54c5716a2e7e744af0c985091259a013
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-theme-converter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-theme-converter/package.nix b/pkgs/by-name/co/code-theme-converter/package.nix
index 01ceba741263..8a18f29199c6 100644
--- a/pkgs/by-name/co/code-theme-converter/package.nix
+++ b/pkgs/by-name/co/code-theme-converter/package.nix
@@ -38,6 +38,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Convert any Visual Studio Code Theme to Sublime Text 3 or IntelliJ IDEA";
     homepage = "https://github.com/tobiastimm/code-theme-converter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
