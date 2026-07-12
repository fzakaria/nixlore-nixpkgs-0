From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlsfonts: 1.0.8 -> 1.0.9
Date: Sun, 12 Jul 2026 10:18:53 +0000
Message-ID: <541004.patch.a32781b63c6c@nixpkgs.nixlore.dev>
In-Reply-To: <541004@nixpkgs.nixlore.dev>
References: <541004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541004/commits/a32781b63c6c814c359fe700062700a85618dacb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlsfonts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlsfonts/package.nix b/pkgs/by-name/xl/xlsfonts/package.nix
index d632b6d9e310..93e17ebe6967 100644
--- a/pkgs/by-name/xl/xlsfonts/package.nix
+++ b/pkgs/by-name/xl/xlsfonts/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xlsfonts";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xlsfonts-${finalAttrs.version}.tar.xz";
-    hash = "sha256-gH+QnqzmhLhm/GOz6WJynBIIIqbJbgUf9RzzULP/ts0=";
+    hash = "sha256-pqLikYAUWNklECY7F10W+YAk3DgW692955tQCfbDsGU=";
   };
 
   strictDeps = true;
