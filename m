From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haxor-news: unstable-2022-04-22 -> 0.4.2
Date: Tue, 26 Aug 2025 18:55:44 +0000
Message-ID: <437224.patch.120cdf29075f@nixpkgs.nixlore.dev>
In-Reply-To: <437224@nixpkgs.nixlore.dev>
References: <437224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437224/commits/120cdf29075f921db46a1ea158fadb47962b013c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haxor-news/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/haxor-news/package.nix b/pkgs/by-name/ha/haxor-news/package.nix
index d57a43d20c95..f37642caa49a 100644
--- a/pkgs/by-name/ha/haxor-news/package.nix
+++ b/pkgs/by-name/ha/haxor-news/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "haxor-news";
-  version = "unstable-2022-04-22";
+  version = "0.4.2";
   format = "setuptools";
 
   # haven't done a stable release in 3+ years, but actively developed
