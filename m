From: =?utf-8?q?Laurent_Sava=C3=ABte?= <laurent@where.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.63.5 -> 0.65.6
Date: Sat, 21 Nov 2026 00:16:48 +0000
Message-ID: <591091.patch.c5c77ed64e31@nixpkgs.nixlore.dev>
In-Reply-To: <591091@nixpkgs.nixlore.dev>
References: <591091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591091/commits/c5c77ed64e319daec634823d06f3cd8ef9ced3b3
X-GitHub-Login: laurentS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index 275083d38ed5..23202f440066 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -12,11 +12,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metabase";
-  version = "0.63.5";
+  version = "0.65.6";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${finalAttrs.version}/metabase.jar";
-    hash = "sha256-dr9ezSvYgweyViXYAmf8VYN15mdWqcQ9EsdSIxHUrLQ=";
+    hash = "sha256-Pyrh3PIL9qDuiUfiQ6j7Rd56K5R30hDt5A6Xqkvctqs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
