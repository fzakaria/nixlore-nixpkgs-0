From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] json-diff: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:00 +0000
Message-ID: <502861.patch.82346a99e8c9@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/82346a99e8c9f27a0267893a40fd0e6ac2247c9d
X-GitHub-Login: noahgitsham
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
