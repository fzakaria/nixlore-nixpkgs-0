From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/64] json-diff: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:22 +0000
Message-ID: <502781.patch.82346a99e8c9@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/82346a99e8c9f27a0267893a40fd0e6ac2247c9d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-diff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/json-diff/package.nix b/pkgs/by-name/js/json-diff/package.nix
index ea94a368396f..b7746e502721 100644
--- a/pkgs/by-name/js/json-diff/package.nix
+++ b/pkgs/by-name/js/json-diff/package.nix
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
     description = "Structural diff for JSON files";
     homepage = "https://github.com/andreyvit/json-diff";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "json-diff";
   };
 })
