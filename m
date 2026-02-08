From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcalc: 1.1.2 -> 1.1.3
Date: Sun, 08 Feb 2026 12:04:30 +0000
Message-ID: <488306.patch.5b427596fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <488306@nixpkgs.nixlore.dev>
References: <488306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488306/commits/5b427596fcaf223ad2d35a9d15753c0bbd83dc9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcalc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcalc/package.nix b/pkgs/by-name/xc/xcalc/package.nix
index a784ed745d13..1be2e96a949d 100644
--- a/pkgs/by-name/xc/xcalc/package.nix
+++ b/pkgs/by-name/xc/xcalc/package.nix
@@ -12,11 +12,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcalc";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xcalc-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hXjfoUV+lCifbW7WFGcUMH2Kc6G1TS9CrxMhtiX8HNQ=";
+    hash = "sha256-huFXthdGeGdaSpEpldzND/TizjKwG91vkb/pMzMySYA=";
   };
 
   strictDeps = true;
