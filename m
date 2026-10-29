From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-config-backup: 2.2.2 -> 2.2.3
Date: Thu, 29 Oct 2026 07:50:54 +0000
Message-ID: <580419.patch.219160a6a6de@nixpkgs.nixlore.dev>
In-Reply-To: <580419@nixpkgs.nixlore.dev>
References: <580419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580419/commits/219160a6a6de5f107e64ee6373e38c3ef0682cf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-config-backup/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
index 426769e39710..ebeccbd172c4 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
@@ -15,14 +15,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-config-backup";
-  version = "2.2.2";
+  version = "2.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DanSheps";
     repo = "netbox-config-backup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PT7/RCpB7SAinQ8McQV59b9ouqqUSoEqEj0ultL37cs=";
+    hash = "sha256-ZIHNTkZQWZRcdknZ7l2ae98XCecwcKmZuAgvx3jEA50=";
   };
 
   build-system = [ setuptools ];
