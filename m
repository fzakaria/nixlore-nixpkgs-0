From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] patch-package: remove me from maintainers
Date: Mon, 23 Mar 2026 23:45:12 +0000
Message-ID: <502861.patch.e1c37df39a4c@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/e1c37df39a4c707d890216c25dc2866a03748916
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patch-package/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/patch-package/package.nix b/pkgs/by-name/pa/patch-package/package.nix
index 7260ca50f888..557458ef98a3 100644
--- a/pkgs/by-name/pa/patch-package/package.nix
+++ b/pkgs/by-name/pa/patch-package/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "patch-package";
     homepage = "https://github.com/ds300/patch-package";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
