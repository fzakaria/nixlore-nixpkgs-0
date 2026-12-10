From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] meshtasticd: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:33 +0000
Message-ID: <600188.patch.a533468512f8@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/a533468512f8b11e41bb1d4daf8a228b1fa06e25
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c34591c11020f13f53957ed57d3b8211c6585717)
---
 pkgs/by-name/me/meshtasticd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meshtasticd/package.nix b/pkgs/by-name/me/meshtasticd/package.nix
index 12989bbd41e7..296dcca0eddf 100644
--- a/pkgs/by-name/me/meshtasticd/package.nix
+++ b/pkgs/by-name/me/meshtasticd/package.nix
@@ -162,6 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "meshtasticd";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
   };
 })
