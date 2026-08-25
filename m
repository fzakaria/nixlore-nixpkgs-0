From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tai-ahom: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:03:38 +0000
Message-ID: <556400.patch.f2ca9d6355aa@nixpkgs.nixlore.dev>
In-Reply-To: <556400@nixpkgs.nixlore.dev>
References: <556400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556400/commits/f2ca9d6355aa9845f1a7cbe2f97ae2402ee29c48
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/ta/tai-ahom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tai-ahom/package.nix b/pkgs/by-name/ta/tai-ahom/package.nix
index 31d61829a534..bce08d3204d6 100644
--- a/pkgs/by-name/ta/tai-ahom/package.nix
+++ b/pkgs/by-name/ta/tai-ahom/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "tai-ahom";
-  version = "unstable-2015-07-06";
+  version = "0-unstable-2015-07-06";
 
   src = fetchurl {
     url = "https://github.com/enabling-languages/tai-languages/raw/b57a3ea4589af69bb8e87c6c4bb7cd367b52f0b7/ahom/.fonts/ttf/.original/AhomUnicode_FromMartin.ttf";
