From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/64] jshint: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:21 +0000
Message-ID: <502781.patch.21b698e9e745@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/21b698e9e74595d4712835ee2ef824f5c05fbc3b
X-GitHub-Login: pyrox0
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
