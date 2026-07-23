From: "Deizuu" <120480615+Deizuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neural-amp-modeler-lv2: set license to gpl3Only
Date: Thu, 23 Jul 2026 22:34:02 +0000
Message-ID: <545062.patch.dd4524831c9d@nixpkgs.nixlore.dev>
In-Reply-To: <545062@nixpkgs.nixlore.dev>
References: <545062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545062/commits/dd4524831c9de54bdc44d08d170d3496e036afec
X-GitHub-Login: Deizuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
index d19d944a863d..5f40313d07da 100644
--- a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
+++ b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     description = "Neural Amp Modeler LV2 plugin implementation";
     homepage = finalAttrs.src.meta.homepage;
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
   };
 })
