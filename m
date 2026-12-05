From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crawl: add iedame to maintainers
Date: Sat, 05 Dec 2026 03:13:39 +0000
Message-ID: <597775.patch.1e9d0c1f8f6c@nixpkgs.nixlore.dev>
In-Reply-To: <597775@nixpkgs.nixlore.dev>
References: <597775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597775/commits/1e9d0c1f8f6c1cfb1ae629902607ca80de85fc7a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/cr/crawl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
index b69e3a35566f..50f13fa762b9 100644
--- a/pkgs/by-name/cr/crawl/package.nix
+++ b/pkgs/by-name/cr/crawl/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.licenses.zlib
       cc0
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = binaryName;
   };
 })
