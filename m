From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-io: 2.21.0 -> 2.22.0
Date: Sat, 02 May 2026 00:37:30 +0000
Message-ID: <515684.patch.64e3c5b23e2b@nixpkgs.nixlore.dev>
In-Reply-To: <515684@nixpkgs.nixlore.dev>
References: <515684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515684/commits/64e3c5b23e2b2f2b7abbbe975d162d93defa7348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-io/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-io/package.nix b/pkgs/by-name/co/commons-io/package.nix
index d287b97d5af1..c940f2db5310 100644
--- a/pkgs/by-name/co/commons-io/package.nix
+++ b/pkgs/by-name/co/commons-io/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.21.0";
+  version = "2.22.0";
   pname = "commons-io";
 
   src = fetchurl {
     url = "mirror://apache/commons/io/binaries/commons-io-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-x2Szn/hbuYWX+8J0ZHV9XAY0L5PQlvtIKpV2MJSic4w=";
+    hash = "sha256-DQ17WESs+TMizYkp7yG103LZdS8i+XqEkfFrlttoTm8=";
   };
 
   installPhase = ''
