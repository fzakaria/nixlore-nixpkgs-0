From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-plugin-prometheus-sd: 1.3.0 -> 1.3.0-pre.1
Date: Wed, 20 May 2026 13:24:45 +0000
Message-ID: <522232.patch.c14aa976688f@nixpkgs.nixlore.dev>
In-Reply-To: <522232@nixpkgs.nixlore.dev>
References: <522232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522232/commits/c14aa976688fb2066d3b72bbe9404d4770444cf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-plugin-prometheus-sd/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
index 88df9778b8e2..08768166dc27 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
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
