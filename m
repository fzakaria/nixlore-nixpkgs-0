From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] tgrep: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:46 +0000
Message-ID: <597230.patch.ca1b827740a5@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/ca1b827740a5a0bcbda565b5773a603ffa35ff04
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tg/tgrep/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index b1279d9d449c..c4dc463fcc5f 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/microsoft/tgrep";
     changelog = "https://github.com/microsoft/tgrep/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "tgrep";
   };
 })
