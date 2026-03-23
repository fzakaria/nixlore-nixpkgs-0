From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] jshint: remove me from maintainers
Date: Mon, 23 Mar 2026 23:44:59 +0000
Message-ID: <502861.patch.21b698e9e745@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/21b698e9e74595d4712835ee2ef824f5c05fbc3b
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jshint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jshint/package.nix b/pkgs/by-name/js/jshint/package.nix
index 3d9dbeb5ed8f..fbfb9faf6bca 100644
--- a/pkgs/by-name/js/jshint/package.nix
+++ b/pkgs/by-name/js/jshint/package.nix
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
     description = "Tool that helps to detect errors and potential problems in your JavaScript code";
     homepage = "https://jshint.com";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "jshint";
   };
 })
