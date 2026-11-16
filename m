From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meowlnir: add logn to maintainers
Date: Mon, 16 Nov 2026 20:40:19 +0000
Message-ID: <589164.patch.d112989e1e49@nixpkgs.nixlore.dev>
In-Reply-To: <589164@nixpkgs.nixlore.dev>
References: <589164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589164/commits/d112989e1e4936eb56a62b41848fb28b329be511
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meowlnir/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meowlnir/package.nix b/pkgs/by-name/me/meowlnir/package.nix
index 1d1596e17504..db9a91a84e11 100644
--- a/pkgs/by-name/me/meowlnir/package.nix
+++ b/pkgs/by-name/me/meowlnir/package.nix
@@ -32,7 +32,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/maunium/meowlnir";
     description = "Opinionated Matrix moderation bot";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ sumnerevans ];
+    maintainers = with lib.maintainers; [
+      sumnerevans
+      logn
+    ];
     mainProgram = "meowlnir";
   };
 })
