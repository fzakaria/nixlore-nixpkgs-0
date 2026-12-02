From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcuboot-imgtool: 2.5.0 -> 2.5.2
Date: Wed, 02 Dec 2026 23:27:25 +0000
Message-ID: <596849.patch.d7723bd25b37@nixpkgs.nixlore.dev>
In-Reply-To: <596849@nixpkgs.nixlore.dev>
References: <596849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596849/commits/d7723bd25b3762a76c2aae064c34829a131b6bc5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e17dd96c213c888a41eee17847333b85a2d97b44)
---
 pkgs/by-name/mc/mcuboot-imgtool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcuboot-imgtool/package.nix b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
index 80d0e36df8e5..e67b462fee22 100644
--- a/pkgs/by-name/mc/mcuboot-imgtool/package.nix
+++ b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
@@ -7,13 +7,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcuboot-imgtool";
-  version = "2.5.0";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "imgtool";
-    hash = "sha256-ImtQKb6wzbSQCV7dWcz6Mu36ezFFDCaDtEsau3cugNk=";
+    hash = "sha256-iHyGn5wkN2xjp8PGT1U8PQ+2n7pWhCdPwm2H5ANj7HQ=";
   };
 
   passthru.updateScript = nix-update-script { };
