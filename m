From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-dns: 1.5.10 -> 1.5.11
Date: Thu, 27 Aug 2026 05:31:11 +0000
Message-ID: <556922.patch.9d53f173c465@nixpkgs.nixlore.dev>
In-Reply-To: <556922@nixpkgs.nixlore.dev>
References: <556922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556922/commits/9d53f173c4655728f7201e9a39031fd39908f154
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix
index 376dd27d979e..140d36a4205f 100644
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix
@@ -9,14 +9,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-plugin-dns";
-  version = "1.5.10";
+  version = "1.5.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "peteeckel";
     repo = "netbox-plugin-dns";
     tag = finalAttrs.version;
-    hash = "sha256-wxTW/qiwp+1CXUeCDJnllEW2oCTjlFVUot7JfWPooaw=";
+    hash = "sha256-9YMUrxqjyp9qixETAf/MpSTKO4HnItPH1qQ1MqGPcv4=";
   };
 
   build-system = [ setuptools ];
