From: "Jason Odoom" <jasonodoom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.6.7 -> 3.6.8
Date: Tue, 17 Feb 2026 07:33:57 +0000
Message-ID: <491315.patch.48144375c407@nixpkgs.nixlore.dev>
In-Reply-To: <491315@nixpkgs.nixlore.dev>
References: <491315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491315/commits/48144375c40772884ed8376ba8eb25cca74e2022
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/traefik/traefik/releases/tag/v3.6.8

Fixes: CVE-2026-25949
---
 pkgs/by-name/tr/traefik/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 433edb817268..a5dda5631657 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   fetchzip,
-  buildGo124Module,
+  buildGo125Module,
   nixosTests,
   nix-update-script,
 }:
 
-buildGo124Module (finalAttrs: {
+buildGo125Module (finalAttrs: {
   pname = "traefik";
-  version = "3.6.7";
+  version = "3.6.8";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-tfCVNfY2qqhTBv6nhHqcoZ5GP7xoCBJNBkEfoMFH5vI=";
+    hash = "sha256-tZSU4DER94BTPrn1wxfew/xoADtvtRAu3O1O7dR3s+c=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-B6H188VR9A4SSyMDh95Z3KqhtyWTo81f0ORxdXeCZu0=";
+  vendorHash = "sha256-ZvAVsyET2g9Y+N7pPn+JG8th2I385wgp5hTgEG9d26o=";
 
   proxyVendor = true;
 
