From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snappymail: 3.1.4 -> 3.2.1
Date: Mon, 07 Dec 2026 22:21:53 +0000
Message-ID: <598976.patch.66e4c1434294@nixpkgs.nixlore.dev>
In-Reply-To: <598976@nixpkgs.nixlore.dev>
References: <598976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598976/commits/66e4c14342943c8f21d2c12458ab924650c532ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappymail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snappymail/package.nix b/pkgs/by-name/sn/snappymail/package.nix
index f396f59eda63..1b032b6d8a53 100644
--- a/pkgs/by-name/sn/snappymail/package.nix
+++ b/pkgs/by-name/sn/snappymail/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "snappymail";
-  version = "3.1.4";
+  version = "3.2.1";
 
   src = fetchurl {
     url = "https://github.com/the-djmaze/snappymail/releases/download/v${version}/snappymail-${version}.tar.gz";
-    sha256 = "sha256-isLfpMeeNEtbBDvizt1cjhij+XE5WoyXcfx5udJ3QXM=";
+    sha256 = "sha256-P5UCeCJpeftyzAGETNmKJk5+xg9yyMiJaVM71gosdu4=";
   };
 
   sourceRoot = "snappymail";
