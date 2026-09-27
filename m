From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-bgp: 0.19.0 -> 0.20.1
Date: Sun, 27 Sep 2026 10:19:21 +0000
Message-ID: <567422.patch.b3e1910ff38f@nixpkgs.nixlore.dev>
In-Reply-To: <567422@nixpkgs.nixlore.dev>
References: <567422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567422/commits/b3e1910ff38f35d8793bce2de3de16cb0cc00299
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
index 0e79cf2632fb..34623ed13d73 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-bgp";
-  version = "0.19.0";
+  version = "0.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-bgp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6LZLsUPC9L9L19KeXJilJvmZYcl6YwqysGO8nFAUmcI=";
+    hash = "sha256-2Cp9bQlFebjFHiwiQV/7estm/0a0OuN/6z9dVUcLrY8=";
   };
 
   build-system = [ setuptools ];
