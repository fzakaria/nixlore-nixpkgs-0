From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/93] broadcom-bt-firmware: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:21 +0000
Message-ID: <516961.patch.00e370b6cb9e@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/00e370b6cb9e4710a785449a47bdfe4a147aaab7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broadcom-bt-firmware/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/br/broadcom-bt-firmware/package.nix b/pkgs/by-name/br/broadcom-bt-firmware/package.nix
index dc53849c9a13..349cdf884e3d 100644
--- a/pkgs/by-name/br/broadcom-bt-firmware/package.nix
+++ b/pkgs/by-name/br/broadcom-bt-firmware/package.nix
@@ -21,8 +21,8 @@ stdenvNoCC.mkDerivation rec {
   ];
 
   unpackCmd = ''
-    mkdir -p ${pname}-${version}
-    cabextract $src --directory ${pname}-${version}
+    mkdir -p broadcom-bt-firmware-${version}
+    cabextract $src --directory broadcom-bt-firmware-${version}
   '';
 
   installPhase = ''
