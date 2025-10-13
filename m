From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crawl, crawl-tiles: add maintainer iedame
Date: Mon, 13 Oct 2025 06:01:23 +0000
Message-ID: <451569.patch.31fa489ef627@nixpkgs.nixlore.dev>
In-Reply-To: <451569@nixpkgs.nixlore.dev>
References: <451569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451569/commits/31fa489ef62775c8134ff509378a3dd7b717f079
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crawl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crawl/package.nix b/pkgs/by-name/cr/crawl/package.nix
index d5a553abe332..0204eef4fa8c 100644
--- a/pkgs/by-name/cr/crawl/package.nix
+++ b/pkgs/by-name/cr/crawl/package.nix
@@ -132,6 +132,6 @@ stdenv.mkDerivation rec {
       zlib
       cc0
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 }
