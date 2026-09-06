From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-dns: 1.5.11 -> 1.7.2
Date: Sun, 06 Sep 2026 04:17:49 +0000
Message-ID: <560412.patch.36a4c8c30e3f@nixpkgs.nixlore.dev>
In-Reply-To: <560412@nixpkgs.nixlore.dev>
References: <560412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560412/commits/36a4c8c30e3f03b65cace2a200cc7b8e5296d249
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
index 140d36a4205f..762e3da0c2a7 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
@@ -9,14 +9,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-plugin-dns";
-  version = "1.5.11";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peteeckel";
     repo = "netbox-plugin-dns";
     tag = finalAttrs.version;
-    hash = "sha256-9YMUrxqjyp9qixETAf/MpSTKO4HnItPH1qQ1MqGPcv4=";
+    hash = "sha256-oHR5bZG3ycFm6dWqStJTq9Dzl8I1/rKRCG+GYmTy+i0=";
   };
 
   build-system = [ setuptools ];
