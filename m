From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] yalc: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:30 +0000
Message-ID: <502861.patch.f46d902ca4fc@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/f46d902ca4fca16f8ddac613aace620d51cf6dc1
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yalc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix
index 5e9fe9c5fbfd..081651184a23 100644
--- a/pkgs/by-name/ya/yalc/package.nix
+++ b/pkgs/by-name/ya/yalc/package.nix
@@ -41,6 +41,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "yalc";
     homepage = "https://github.com/wclr/yalc";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
