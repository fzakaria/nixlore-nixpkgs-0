From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlights: 2026.16 -> 2026.18
Date: Tue, 08 Sep 2026 18:32:54 +0000
Message-ID: <561364.patch.e094d88e752e@nixpkgs.nixlore.dev>
In-Reply-To: <561364@nixpkgs.nixlore.dev>
References: <561364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561364/commits/e094d88e752e80f187484c85dcbb8e6400e04511
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlights/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index ead8d46c2038..9aca0ce34c82 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "xlights";
-  version = "2026.16";
+  version = "2026.18";
 
   src = fetchurl {
     url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
-    hash = "sha256-JadeIsb2LoAYCW+K09dzpYpxb0deVyUrYLoXThiTFuQ=";
+    hash = "sha256-Yq/7iLmpsDz1Fkl0rGm87+NcVZcZ0VezNk5NSlq0IUs=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
