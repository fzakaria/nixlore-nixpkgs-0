From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mujs: 1.3.6 -> 1.3.10
Date: Fri, 06 Mar 2026 16:39:52 +0000
Message-ID: <497263.patch.a5b38234e4ab@nixpkgs.nixlore.dev>
In-Reply-To: <497263@nixpkgs.nixlore.dev>
References: <497263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497263/commits/a5b38234e4abad65ec2be3e39d1a1d01878849d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mujs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mujs/package.nix b/pkgs/by-name/mu/mujs/package.nix
index e933ee95d8cc..b63d8f42a106 100644
--- a/pkgs/by-name/mu/mujs/package.nix
+++ b/pkgs/by-name/mu/mujs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujs";
-  version = "1.3.6";
+  version = "1.3.10";
 
   src = fetchurl {
     url = "https://mujs.com/downloads/mujs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-fPOl5iLP9BkD7/8DNFGPyUrwYyVnUsOLpGGKUZHkTxg=";
+    hash = "sha256-bjbBXbuE/4WTICl8kAhS8kGxMae23a6maayaZb11Vxw=";
   };
 
   buildInputs = [ readline ];
