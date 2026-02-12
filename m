From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libuuu: Mark support on aarch64-linux
Date: Thu, 12 Feb 2026 16:36:21 +0000
Message-ID: <489843.patch.bbfeb94a3a9f@nixpkgs.nixlore.dev>
In-Reply-To: <489843@nixpkgs.nixlore.dev>
References: <489843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489843/commits/bbfeb94a3a9f140f3739c96011596fc196104ae3
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pypi archive seems to now contain build artefacts for both
platforms.
---
 pkgs/development/python-modules/libuuu/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
index f3d18481b265..b59f32fab0f2 100644
--- a/pkgs/development/python-modules/libuuu/default.nix
+++ b/pkgs/development/python-modules/libuuu/default.nix
@@ -59,10 +59,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/nxp-imx/mfgtools/tree/master/wrapper";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    badPlatforms = [
-      # The pypi archive does not contain the pre-built library for these platforms
-      "aarch64-linux"
-      "x86_64-darwin"
-    ];
   };
 }
