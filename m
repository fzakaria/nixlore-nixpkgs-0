From: "novalkun" <43009254+novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] static-server: add novalkun to maintainers
Date: Fri, 18 Sep 2026 09:16:23 +0000
Message-ID: <564497.patch.671764b75156@nixpkgs.nixlore.dev>
In-Reply-To: <564497@nixpkgs.nixlore.dev>
References: <564497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564497/commits/671764b751564e05c17bf0862b7a600f439e5797
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5a200ad8738c3f491ad2b9daa4ef5bbee2016f6)
---
 pkgs/by-name/st/static-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/static-server/package.nix b/pkgs/by-name/st/static-server/package.nix
index 0b3f87f69e31..4e655444d30f 100644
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
