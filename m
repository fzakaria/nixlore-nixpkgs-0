From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-topology-views: 4.7.0 -> 5.0.0
Date: Sat, 31 Oct 2026 02:58:48 +0000
Message-ID: <581244.patch.27c1e4490864@nixpkgs.nixlore.dev>
In-Reply-To: <581244@nixpkgs.nixlore.dev>
References: <581244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581244/commits/27c1e449086409ded47487184249f61c9ec2a0da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-topology-views/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
index e15f0e717493..20f59ab2dcd5 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-topology-views";
-  version = "4.7.0";
+  version = "5.0.0";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "netbox-community";
     repo = "netbox-topology-views";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V91L58tZVcIR7ml/RohmJ2QogsbabceskwGLZjS/W+U=";
+    hash = "sha256-Gu8VZ1QmphhwW4nRyTSfnJ3vMGcnfC1pPeQrVCFMASE=";
   };
 
   build-system = [ setuptools ];
