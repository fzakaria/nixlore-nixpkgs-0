From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-napalm-plugin: 0.3.6 -> 0.3.7
Date: Wed, 07 Oct 2026 15:58:47 +0000
Message-ID: <571381.patch.9f9beb710f3e@nixpkgs.nixlore.dev>
In-Reply-To: <571381@nixpkgs.nixlore.dev>
References: <571381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571381/commits/9f9beb710f3ed9d26c696bf3bfef6d23b39b26e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-napalm-plugin/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
index 7c0237ce202c..d40f09a9d3ba 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
@@ -12,7 +12,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-napalm-plugin";
-  version = "0.3.6";
+  version = "0.3.7";
   pyproject = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "netbox-community";
     repo = "netbox-napalm-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t3/iSfqtwBGI78aChZlV5XNx54DrVoH9UTZXVj4oDcs=";
+    hash = "sha256-WUG+TcC1GZk50lfRwlcfc9XgIqlkFBtjMN2mJL/XFrg=";
   };
 
   build-system = [ setuptools ];
