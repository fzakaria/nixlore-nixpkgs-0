From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-routing: 0.5.0 -> 0.5.1
Date: Sat, 31 Oct 2026 02:59:24 +0000
Message-ID: <581245.patch.78f25b394de4@nixpkgs.nixlore.dev>
In-Reply-To: <581245@nixpkgs.nixlore.dev>
References: <581245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581245/commits/78f25b394de46c3f55f3a3e358a48a9a7282965c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
index eff1373f69cb..5fbdd31c270b 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
@@ -11,14 +11,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-routing";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DanSheps";
     repo = "netbox-routing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zi5xumpVwqxhKKuNvt3Y/TiB++UNTjrMD9JerH3oNGo=";
+    hash = "sha256-e4CSO1Tl4J7Nwmqp4Pi+x7h61elgtzBOco/GclT1VtU=";
   };
 
   build-system = [ setuptools ];
