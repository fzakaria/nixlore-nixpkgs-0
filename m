From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] certstrap: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 08:56:43 +0000
Message-ID: <584870.patch.f63ea65d91da@nixpkgs.nixlore.dev>
In-Reply-To: <584870@nixpkgs.nixlore.dev>
References: <584870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584870/commits/f63ea65d91daba66982e980d87eeb54aa39b205f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ce/certstrap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/certstrap/package.nix b/pkgs/by-name/ce/certstrap/package.nix
index 1c40ecd2c751..b0e204c75509 100644
--- a/pkgs/by-name/ce/certstrap/package.nix
+++ b/pkgs/by-name/ce/certstrap/package.nix
@@ -35,6 +35,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/square/certstrap";
     changelog = "https://github.com/square/certstrap/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
