From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-plugin-prometheus-sd: 2.0.0 -> 2.2.0
Date: Sun, 27 Sep 2026 10:17:01 +0000
Message-ID: <567421.patch.e16c582eb477@nixpkgs.nixlore.dev>
In-Reply-To: <567421@nixpkgs.nixlore.dev>
References: <567421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567421/commits/e16c582eb477d964a8efea986beaaa3103c96134
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
index 3480a252638c..fce72ae26d74 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -17,14 +17,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-plugin-prometheus-sd";
-  version = "2.0.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FlxPeters";
     repo = "netbox-plugin-prometheus-sd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/TvpRRtyCNPmAuFk+wmcJldDniHEkV1t4Vvwa9Sl5eg=";
+    hash = "sha256-Qzbq779vMWUo+W0h8SgEW85OH1BUrCg7L3yjGskAqec=";
   };
 
   build-system = [ poetry-core ];
