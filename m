From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-topology-views: 5.0.0 -> 5.0.3
Date: Tue, 24 Nov 2026 03:27:39 +0000
Message-ID: <592407.patch.e2fb32b448ef@nixpkgs.nixlore.dev>
In-Reply-To: <592407@nixpkgs.nixlore.dev>
References: <592407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592407/commits/e2fb32b448ef4a7d93474e9e3b27192d3f629e33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-topology-views/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
index 23cc6856ec5d..c25ca4e2380e 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
@@ -10,7 +10,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "netbox-topology-views";
-  version = "5.0.0";
+  version = "5.0.3";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "netbox-community";
     repo = "netbox-topology-views";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gu8VZ1QmphhwW4nRyTSfnJ3vMGcnfC1pPeQrVCFMASE=";
+    hash = "sha256-2c+WVJCo7zKj+O/S19ZjKsdT14YM8ek/YpL6SlBIxgU=";
   };
 
   build-system = [ setuptools ];
