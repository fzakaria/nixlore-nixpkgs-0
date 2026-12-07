From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/51] nettle: point attribute to nettle_4
Date: Mon, 07 Dec 2026 22:58:36 +0000
Message-ID: <598990.patch.18149a1e0b62@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/18149a1e0b622af0013942dddfa791463acdd9d4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a705650692e..99a7a2a4cc81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5747,7 +5747,7 @@ with pkgs;
 
   nettle_3 = import ../development/libraries/nettle { inherit callPackage fetchurl; };
   nettle_4 = import ../development/libraries/nettle/4.nix { inherit callPackage fetchurl; };
-  nettle = nettle_3;
+  nettle = nettle_4;
 
   libnghttp2 = nghttp2.lib;
 
