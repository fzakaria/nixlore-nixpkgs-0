From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meowlnir: add logn to maintainers
Date: Sun, 06 Dec 2026 15:20:48 +0000
Message-ID: <598345.patch.42aaf6c86844@nixpkgs.nixlore.dev>
In-Reply-To: <598345@nixpkgs.nixlore.dev>
References: <598345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598345/commits/42aaf6c8684431093a9a42edf7534c0b2d08d617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d112989e1e4936eb56a62b41848fb28b329be511)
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
