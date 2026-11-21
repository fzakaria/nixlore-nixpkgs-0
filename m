From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-secrets: 3.1.2 -> 3.2.0
Date: Sat, 21 Nov 2026 05:22:29 +0000
Message-ID: <591168.patch.b82965e815e4@nixpkgs.nixlore.dev>
In-Reply-To: <591168@nixpkgs.nixlore.dev>
References: <591168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591168/commits/b82965e815e4b24ac668f2febd8d7bce13aa3bfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
index 5c2bbeea8bda..a7ceaa0e22a7 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "netbox-secrets";
-  version = "3.1.2";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Onemind-Services-LLC";
     repo = "netbox-secrets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fCeghFaCPhP2aG8A8WIQDkkEk5ueIZ797hq1c6xhZnY=";
+    hash = "sha256-1z1MtA9ej+xlASvIzs9mXmwxLhHSO/35nWjn8x/MkMk=";
   };
 
   build-system = [ setuptools ];
