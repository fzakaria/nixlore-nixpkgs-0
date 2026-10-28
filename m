From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-security: 1.6.8 -> 1.6.9
Date: Wed, 28 Oct 2026 14:36:40 +0000
Message-ID: <580078.patch.f5b65de6f422@nixpkgs.nixlore.dev>
In-Reply-To: <580078@nixpkgs.nixlore.dev>
References: <580078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580078/commits/f5b65de6f422073ccb90c5627f572be6722ec07d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
index 5cf75f551d28..acd3fff16221 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-security";
-  version = "1.6.8";
+  version = "1.6.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andy-shady-org";
     repo = "netbox-security";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kcE0M4gcB7cl2XDP4AIX2Ib+IVBnKOmSruUmx1JMMNk=";
+    hash = "sha256-g98duP/oxEHibIHvV0Fjib2n8+5+ScV2gadwKg0UUcU=";
   };
 
   build-system = [ setuptools ];
