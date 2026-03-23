From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/64] js-beautify: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:19 +0000
Message-ID: <502781.patch.706501dc33fb@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/706501dc33fb5f85c48b046d5f797cfc1f6ddb66
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/js-beautify/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/js-beautify/package.nix b/pkgs/by-name/js/js-beautify/package.nix
index ae49398ae2b2..8ddafc3eed9e 100644
--- a/pkgs/by-name/js/js-beautify/package.nix
+++ b/pkgs/by-name/js/js-beautify/package.nix
@@ -43,7 +43,7 @@ buildNpmPackage (finalAttrs: {
     description = "Beautifier for javascript";
     homepage = "https://beautifier.io/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "js-beautify";
   };
 })
