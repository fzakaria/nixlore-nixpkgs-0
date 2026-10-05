From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-security: 1.6.4 -> 1.6.8
Date: Mon, 05 Oct 2026 08:43:12 +0000
Message-ID: <570432.patch.11b2a81370ab@nixpkgs.nixlore.dev>
In-Reply-To: <570432@nixpkgs.nixlore.dev>
References: <570432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570432/commits/11b2a81370abde713bdf6a40a33d12b59fcd1a58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
index 8de42f3d5ba5..5cf75f551d28 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-security";
-  version = "1.6.4";
+  version = "1.6.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andy-shady-org";
     repo = "netbox-security";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jZ9SFAI9RhOIFHiYYx5puoYJtUsMiyzzI4lH4qzMoac=";
+    hash = "sha256-kcE0M4gcB7cl2XDP4AIX2Ib+IVBnKOmSruUmx1JMMNk=";
   };
 
   build-system = [ setuptools ];
