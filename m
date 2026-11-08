From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] do-agent: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 09:17:06 +0000
Message-ID: <584876.patch.befe902576fd@nixpkgs.nixlore.dev>
In-Reply-To: <584876@nixpkgs.nixlore.dev>
References: <584876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584876/commits/befe902576fd1035fd61f7d24cbbf0bf4b949add
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/do/do-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/do-agent/package.nix b/pkgs/by-name/do/do-agent/package.nix
index 4ee14e5463e3..b56a70056b58 100644
--- a/pkgs/by-name/do/do-agent/package.nix
+++ b/pkgs/by-name/do/do-agent/package.nix
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/digitalocean/do-agent";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.linux;
   };
 })
