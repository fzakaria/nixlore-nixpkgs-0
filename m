From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ugm: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 08:56:04 +0000
Message-ID: <584869.patch.7367d2a90455@nixpkgs.nixlore.dev>
In-Reply-To: <584869@nixpkgs.nixlore.dev>
References: <584869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584869/commits/7367d2a904552d82cf580fc81ba815dc27855943
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ug/ugm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ug/ugm/package.nix b/pkgs/by-name/ug/ugm/package.nix
index 99781b712bc0..ca315ac00239 100644
--- a/pkgs/by-name/ug/ugm/package.nix
+++ b/pkgs/by-name/ug/ugm/package.nix
@@ -36,6 +36,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "ugm";
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
