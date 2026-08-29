From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlights: 2026.15 -> 2026.16
Date: Sat, 29 Aug 2026 09:55:57 +0000
Message-ID: <557652.patch.9318d7010041@nixpkgs.nixlore.dev>
In-Reply-To: <557652@nixpkgs.nixlore.dev>
References: <557652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557652/commits/9318d7010041506a5483d33d07c4f3380367ca62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlights/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
index ef096a912ea8..ead8d46c2038 100644
--- a/pkgs/by-name/xl/xlights/package.nix
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "xlights";
-  version = "2026.15";
+  version = "2026.16";
 
   src = fetchurl {
     url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
-    hash = "sha256-CbX6/6gIPGCHUVcJjtTXZkOd4seFxlHRMJ+g+9l2zUA=";
+    hash = "sha256-JadeIsb2LoAYCW+K09dzpYpxb0deVyUrYLoXThiTFuQ=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
