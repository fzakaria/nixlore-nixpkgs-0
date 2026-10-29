From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-lifecycle: 1.1.10 -> 1.1.11
Date: Thu, 29 Oct 2026 07:54:49 +0000
Message-ID: <580420.patch.0eb4062ee2b1@nixpkgs.nixlore.dev>
In-Reply-To: <580420@nixpkgs.nixlore.dev>
References: <580420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580420/commits/0eb4062ee2b1922cb7c2f8d2d83e68329bd81a3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
index a2b9e442e78f..1baaa90e021e 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
@@ -11,14 +11,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-lifecycle";
-  version = "1.1.10";
+  version = "1.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DanSheps";
     repo = "netbox-lifecycle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XJRToa07iMVMg6AmA0v9OHsF75ZtS74OByKIKLzErBM=";
+    hash = "sha256-twTGoObMQuBqBsIih5ZCT0tlO2ucXMqT4fJrWQX8DhU=";
   };
 
   build-system = [ setuptools ];
