From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-security: 1.6.2 -> 1.6.4
Date: Fri, 25 Sep 2026 04:43:43 +0000
Message-ID: <566713.patch.6d93f5365ef5@nixpkgs.nixlore.dev>
In-Reply-To: <566713@nixpkgs.nixlore.dev>
References: <566713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566713/commits/6d93f5365ef5e5bd2bf7326d62fe19e083057d36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
index 1bc0c6cd98cd..8de42f3d5ba5 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-security";
-  version = "1.6.2";
+  version = "1.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andy-shady-org";
     repo = "netbox-security";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/lPKasyDhfjyHWIE6PtVzpbfPdwmvLWH2P7modGKEiI=";
+    hash = "sha256-jZ9SFAI9RhOIFHiYYx5puoYJtUsMiyzzI4lH4qzMoac=";
   };
 
   build-system = [ setuptools ];
