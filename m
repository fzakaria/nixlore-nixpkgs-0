From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netboxPlugins.netbox-fms: fix meta.changelog
Date: Sat, 26 Sep 2026 12:20:38 +0000
Message-ID: <567151.patch.994894afd356@nixpkgs.nixlore.dev>
In-Reply-To: <567151@nixpkgs.nixlore.dev>
References: <567151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567151/commits/994894afd356e638d1574d9a563eec91511aabf1
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
index a8c59234ad30..1ef6787b91c4 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-fms/package.nix
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "NetBox plugin for Fiber Management System: fiber cable management, splice planning, and circuit provisioning";
     homepage = "https://jsenecal.github.io/netbox-fms/";
-    changelog = "https://jsenecal.github.io/netbox-fms/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/jsenecal/netbox-fms/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ felbinger ];
     platforms = lib.platforms.linux;
