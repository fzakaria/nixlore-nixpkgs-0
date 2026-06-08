From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] immudb: add hythera as maintainer
Date: Mon, 08 Jun 2026 15:36:02 +0000
Message-ID: <529570.patch.3982b13c0d01@nixpkgs.nixlore.dev>
In-Reply-To: <529570@nixpkgs.nixlore.dev>
References: <529570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529570/commits/3982b13c0d01eb589ee2661fffed60753a697f32
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immudb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immudb/package.nix b/pkgs/by-name/im/immudb/package.nix
index 2c94ce05f754..b09aab42e53d 100644
--- a/pkgs/by-name/im/immudb/package.nix
+++ b/pkgs/by-name/im/immudb/package.nix
@@ -71,6 +71,6 @@ buildGoModule (finalAttrs: {
       asl20
       bsl11
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hythera ];
   };
 })
