From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherape: 0.9.21 -> 0.9.22
Date: Tue, 14 Apr 2026 12:46:32 +0000
Message-ID: <509955.patch.9e45b43c5374@nixpkgs.nixlore.dev>
In-Reply-To: <509955@nixpkgs.nixlore.dev>
References: <509955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509955/commits/9e45b43c5374a27799394c5b5d149c14581bd055
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherape/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etherape/package.nix b/pkgs/by-name/et/etherape/package.nix
index 6dd181e18be8..2ea73e51fbfc 100644
--- a/pkgs/by-name/et/etherape/package.nix
+++ b/pkgs/by-name/et/etherape/package.nix
@@ -13,10 +13,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherape";
-  version = "0.9.21";
+  version = "0.9.22";
   src = fetchurl {
     url = "mirror://sourceforge/etherape/etherape-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-SckN87uIDTxg36xERMqPxdaLqPNrgg7V+Hc4HJoHF1w=";
+    sha256 = "sha256-6UxVArQKeyKMCsptMa/eyQELx/0QG6ZIpiacEBXnIGs=";
   };
 
   strictDeps = true;
