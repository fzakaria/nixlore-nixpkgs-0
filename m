From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portmod: 2.9.2 -> 2.9.1
Date: Tue, 04 Aug 2026 19:10:43 +0000
Message-ID: <549262.patch.a0759aed89ed@nixpkgs.nixlore.dev>
In-Reply-To: <549262@nixpkgs.nixlore.dev>
References: <549262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549262/commits/a0759aed89ed13e2f96e5ab67be6e691ba8bf7b9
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
