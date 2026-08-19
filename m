From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-logging: 1.3.6 -> 1.4.0
Date: Wed, 19 Aug 2026 00:41:02 +0000
Message-ID: <554133.patch.103f0e5fc7c4@nixpkgs.nixlore.dev>
In-Reply-To: <554133@nixpkgs.nixlore.dev>
References: <554133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554133/commits/103f0e5fc7c41e0e320af317d3999018b9821b06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-logging/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-logging/package.nix b/pkgs/by-name/co/commons-logging/package.nix
index ef720f191cd1..9d7ec4b913d3 100644
--- a/pkgs/by-name/co/commons-logging/package.nix
+++ b/pkgs/by-name/co/commons-logging/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "commons-logging";
-  version = "1.3.6";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "mirror://apache/commons/logging/binaries/commons-logging-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "sha256-7+wHpv5x63E2u4KEStKz17DIOfqokYzwp/Q1/tBOBxE=";
+    sha256 = "sha256-CEOFR0SEtbEULR0RWVc7dC6FUOZ/eTForuo5tabGn20=";
   };
 
   installPhase = ''
