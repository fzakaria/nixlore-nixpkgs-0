From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findent: 4.4.2 -> 4.4.3
Date: Thu, 05 Nov 2026 03:49:19 +0000
Message-ID: <583449.patch.1f8b3a7a3e65@nixpkgs.nixlore.dev>
In-Reply-To: <583449@nixpkgs.nixlore.dev>
References: <583449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583449/commits/1f8b3a7a3e654d6533cd3ef294ad9d8289dde4b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index 7dc2681b5845..694bc9c2acd5 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "findent";
-  version = "4.4.2";
+  version = "4.4.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/findent/findent-${finalAttrs.version}.tar.gz";
-    hash = "sha256-AFoKjLjiXIqrELo+BzWiawCDUoEEDuTTRTWAyoYE4Hg=";
+    hash = "sha256-N9ht5oJUO6VlXAOQfCiIwtZvKaBpndDZUffTJ7RnjSg=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
