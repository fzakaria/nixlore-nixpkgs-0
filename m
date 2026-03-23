From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] fauna-shell: remove me from maintainers
Date: Mon, 23 Mar 2026 23:44:48 +0000
Message-ID: <502861.patch.d74422efca7a@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/d74422efca7ac30a29a6578a28ba514024647ee8
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fauna-shell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fauna-shell/package.nix b/pkgs/by-name/fa/fauna-shell/package.nix
index 48406468ab41..365b6497c41e 100644
--- a/pkgs/by-name/fa/fauna-shell/package.nix
+++ b/pkgs/by-name/fa/fauna-shell/package.nix
@@ -59,7 +59,7 @@ buildNpmPackage (finalAttrs: {
     description = "Interactive shell for FaunaDB";
     homepage = "https://github.com/fauna/fauna-shell";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "fauna";
   };
 })
