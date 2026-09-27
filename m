From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-routing: 0.4.3 -> 0.5.0
Date: Sun, 27 Sep 2026 10:15:16 +0000
Message-ID: <567420.patch.858383622c96@nixpkgs.nixlore.dev>
In-Reply-To: <567420@nixpkgs.nixlore.dev>
References: <567420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567420/commits/858383622c965c84ff68915e386d6ad37cea4ae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
index 76f3da9f2291..eff1373f69cb 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
@@ -11,14 +11,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-routing";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DanSheps";
     repo = "netbox-routing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
+    hash = "sha256-Zi5xumpVwqxhKKuNvt3Y/TiB++UNTjrMD9JerH3oNGo=";
   };
 
   build-system = [ setuptools ];
