From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwud: 1.0.7 -> 1.0.8
Date: Tue, 14 Jul 2026 19:43:28 +0000
Message-ID: <541921.patch.bcd27a4b674e@nixpkgs.nixlore.dev>
In-Reply-To: <541921@nixpkgs.nixlore.dev>
References: <541921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541921/commits/bcd27a4b674e1e91ffa0a36c1ceb950a4d122500
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xw/xwud/package.nix b/pkgs/by-name/xw/xwud/package.nix
index c7bf3f5cdd63..a2f4a350cadd 100644
--- a/pkgs/by-name/xw/xwud/package.nix
+++ b/pkgs/by-name/xw/xwud/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xwud";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xwud-${finalAttrs.version}.tar.xz";
-    hash = "sha256-5Vy+2rNtel9nGr+OWUiIr8SMqhFtUdQp6lPqMX7Axh4=";
+    hash = "sha256-LigmSMNAGP2HAFK42BTqTTWtn9ubz8i9xaBoIsD4bpk=";
   };
 
   strictDeps = true;
