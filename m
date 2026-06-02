From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-bgp: 0.18.1 -> 0.19.0
Date: Tue, 02 Jun 2026 13:00:30 +0000
Message-ID: <527128.patch.f83fc75975c6@nixpkgs.nixlore.dev>
In-Reply-To: <527128@nixpkgs.nixlore.dev>
References: <527128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527128/commits/f83fc75975c6709dddbaffd3e450a2ea7c725e1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
index 2e6d1d74bb19..c45019b75b23 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "netbox-bgp";
-  version = "0.18.1";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-bgp";
     tag = "v${version}";
-    hash = "sha256-CLvtu4Xhja1hU48uAF1aEMNInc3FiworYvgGykQtWV4=";
+    hash = "sha256-6LZLsUPC9L9L19KeXJilJvmZYcl6YwqysGO8nFAUmcI=";
   };
 
   build-system = [ setuptools ];
