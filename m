From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-topology-views: 4.5.1 -> 4.7.0
Date: Sun, 27 Sep 2026 10:15:03 +0000
Message-ID: <567419.patch.501e9a51ef34@nixpkgs.nixlore.dev>
In-Reply-To: <567419@nixpkgs.nixlore.dev>
References: <567419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567419/commits/501e9a51ef3421536bbfb1abee20738a2b14b580
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-topology-views/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
index 4e06008e1773..e15f0e717493 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-topology-views";
-  version = "4.5.1";
+  version = "4.7.0";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "netbox-community";
     repo = "netbox-topology-views";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uKxIu8IPeEwBdRbtQaLWGwLnxvFyJ5FrScsU/ufyTuM=";
+    hash = "sha256-V91L58tZVcIR7ml/RohmJ2QogsbabceskwGLZjS/W+U=";
   };
 
   build-system = [ setuptools ];
