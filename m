From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] netboxPlugins.netbox-lifecycle: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:09 +0000
Message-ID: <531178.patch.25fabcae2e58@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/25fabcae2e58b4be03744d7eed881f5da7988207
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
index c744d28dc46b..3dbbdb0b78e2 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
@@ -34,6 +34,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_lifecycle" ];
 
+  passthru.pluginName = "netbox_lifecycle";
+
   dependencies = [ django-polymorphic ];
 
   meta = {
