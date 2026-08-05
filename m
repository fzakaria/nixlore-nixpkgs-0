From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vault: 2.0.3 -> 2.2.2
Date: Wed, 05 Aug 2026 01:26:49 +0000
Message-ID: <549363.patch.a812ea1f3017@nixpkgs.nixlore.dev>
In-Reply-To: <549363@nixpkgs.nixlore.dev>
References: <549363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549363/commits/a812ea1f3017e2b5486d7686646acca3b78ea806
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vault/package.nix b/pkgs/by-name/va/vault/package.nix
index 8e3fa927f27b..ad8d2772da25 100644
--- a/pkgs/by-name/va/vault/package.nix
+++ b/pkgs/by-name/va/vault/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vault";
-  version = "2.0.3";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-s6Muogxe+jvre1qZYRiSGTDgMf0+BVsSOwyxF6+Aa2o=";
+    hash = "sha256-Xh59Pcvk3fD0HTbELOoAGIHLYTAYOgUe0fpJMdqQw70=";
   };
 
-  vendorHash = "sha256-utF/CgWNtJNin5NIq7ZGjNc7YbjAuN5nm/G57uQal94=";
+  vendorHash = "sha256-SsrKAscgdaMGD8Xrau0+hHczIIZwxXG5NPB9Eeudco0=";
 
   proxyVendor = true;
 
