From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-custom-objects: 0.6.1 -> 0.7.0
Date: Thu, 17 Sep 2026 05:38:56 +0000
Message-ID: <564112.patch.88795b1cb48b@nixpkgs.nixlore.dev>
In-Reply-To: <564112@nixpkgs.nixlore.dev>
References: <564112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564112/commits/88795b1cb48bd94d4ef1bdccff25bdf7f7cd6c95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-custom-objects/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
index 18ca75acb9cb..02a4c217bdcd 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-custom-objects";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netboxlabs";
     repo = "netbox-custom-objects";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3ftZQWymD23+k29t6s6IE12JMvfGBcqaGZaFyaEWwrE=";
+    hash = "sha256-9x2pn55JNHvbFqi/xW9op2fcvyrjbqAvPeIo8AmbM88=";
   };
 
   build-system = [ setuptools ];
