From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-napalm-plugin: 0.3.5 -> 0.3.6
Date: Sun, 27 Sep 2026 10:27:20 +0000
Message-ID: <567426.patch.5e8368be078a@nixpkgs.nixlore.dev>
In-Reply-To: <567426@nixpkgs.nixlore.dev>
References: <567426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567426/commits/5e8368be078a69d7f41d7b2532615c095f87759b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-napalm-plugin/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
index ab2b70078627..7c0237ce202c 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-napalm-plugin";
-  version = "0.3.5";
+  version = "0.3.6";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "netbox-community";
     repo = "netbox-napalm-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dtoiA6gvWL6aGBHmHTwqK8L0qRyA83GcUCGAmg9Xo8w=";
+    hash = "sha256-t3/iSfqtwBGI78aChZlV5XNx54DrVoH9UTZXVj4oDcs=";
   };
 
   build-system = [ setuptools ];
