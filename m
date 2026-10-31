From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-custom-objects: 0.7.0 -> 1.0.0
Date: Sat, 31 Oct 2026 10:10:13 +0000
Message-ID: <581326.patch.0f78991bf5a6@nixpkgs.nixlore.dev>
In-Reply-To: <581326@nixpkgs.nixlore.dev>
References: <581326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581326/commits/0f78991bf5a6a726833beba43711d719ec0b5b09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox/plugins/netbox-custom-objects/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
index 02a4c217bdcd..8c9c08efd420 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-custom-objects";
-  version = "0.7.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netboxlabs";
     repo = "netbox-custom-objects";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9x2pn55JNHvbFqi/xW9op2fcvyrjbqAvPeIo8AmbM88=";
+    hash = "sha256-VY31ITIqVpuW3jPOhozTKUL6ka2CE80w+guaksjg8zw=";
   };
 
   build-system = [ setuptools ];
