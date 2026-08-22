From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmod: 2.9.2 -> 2.9.1
Date: Sat, 22 Aug 2026 16:11:30 +0000
Message-ID: <555437.patch.c023b655b704@nixpkgs.nixlore.dev>
In-Reply-To: <555437@nixpkgs.nixlore.dev>
References: <555437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555437/commits/c023b655b704be63ab995eb190bdabde64da8eb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portmod/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 3ebec998ab4d..1eb6f2f75d53 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  version = "2.9.2";
+  version = "2.9.1";
 
   src = fetchFromGitLab {
     owner = "portmod";
