From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] chore: add myself as maintainer
Date: Mon, 02 Mar 2026 15:36:06 +0000
Message-ID: <495870.patch.a06a2590790b@nixpkgs.nixlore.dev>
In-Reply-To: <495870@nixpkgs.nixlore.dev>
References: <495870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495870/commits/a06a2590790b1c438f649e28c1b21e6d9982ce89
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roborev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roborev/package.nix b/pkgs/by-name/ro/roborev/package.nix
index 813b97febb6e..7a1d618b9978 100644
--- a/pkgs/by-name/ro/roborev/package.nix
+++ b/pkgs/by-name/ro/roborev/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
     description = "Continuous background code review for coding agents";
     homepage = "https://github.com/roborev-dev/roborev";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ cpcloud ];
     mainProgram = "roborev";
   };
 })
