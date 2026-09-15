From: "novalkun" <43009254+novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] static-server: add novalkun to maintainers
Date: Tue, 15 Sep 2026 13:40:21 +0000
Message-ID: <563587.patch.d5a200ad8738@nixpkgs.nixlore.dev>
In-Reply-To: <563587@nixpkgs.nixlore.dev>
References: <563587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563587/commits/d5a200ad8738c3f491ad2b9daa4ef5bbee2016f6
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/static-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/static-server/package.nix b/pkgs/by-name/st/static-server/package.nix
index f0bcd23fa337..8f0e4fa79aa4 100644
--- a/pkgs/by-name/st/static-server/package.nix
+++ b/pkgs/by-name/st/static-server/package.nix
@@ -53,7 +53,7 @@ buildGoModule (finalAttrs: {
     description = "Simple, zero-configuration HTTP server CLI for serving static files";
     homepage = "https://github.com/eliben/static-server";
     license = lib.licenses.unlicense;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.novalkun ];
     mainProgram = "static-server";
   };
 })
