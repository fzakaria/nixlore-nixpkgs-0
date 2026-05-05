From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-plugin-prometheus-sd: 1.3.0 -> 1.3.0-pre.1
Date: Tue, 05 May 2026 03:17:51 +0000
Message-ID: <516721.patch.fe3d17cf392f@nixpkgs.nixlore.dev>
In-Reply-To: <516721@nixpkgs.nixlore.dev>
References: <516721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516721/commits/fe3d17cf392fb96268baf2c97444a91d2be98af1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-plugin-prometheus-sd/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index 88df9778b8e2..08768166dc27 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "netbox-plugin-prometheus-sd";
-  version = "1.3.0";
+  version = "1.3.0-pre.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FlxPeters";
     repo = "netbox-plugin-prometheus-sd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2SVfWkw6/AkDihWp9chU8rTqLiSn9ax4uLaK1xydfGM=";
+    hash = "sha256-jmCG4AVdsgyxHJ6VS4bdvfahXLNcnzzLnm78RD3GEi4=";
   };
 
   postPatch = ''
