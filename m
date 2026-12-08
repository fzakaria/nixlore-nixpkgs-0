From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: 2.1.0 -> 2.1.1
Date: Tue, 08 Dec 2026 19:11:37 +0000
Message-ID: <599538.patch.37a6b027b9ea@nixpkgs.nixlore.dev>
In-Reply-To: <599538@nixpkgs.nixlore.dev>
References: <599538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599538/commits/37a6b027b9ea656d4de096cbadbd76b0e47c832c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/consul/package.nix b/pkgs/by-name/co/consul/package.nix
index 0d3b12e6e7af..0474059b9fd2 100644
--- a/pkgs/by-name/co/consul/package.nix
+++ b/pkgs/by-name/co/consul/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "consul";
-  version = "2.1.0";
+  version = "2.1.1";
 
   # Note: Currently only release tags are supported, because they have the Consul UI
   # vendored. See
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     owner = "hashicorp";
     repo = "consul";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fXkp9/EyZ/SqyUnxXZw/zwf9MO0dmO0Mpbmrygnw3oQ=";
+    hash = "sha256-PRQLOMJoayju4qcBFoXQeSdZ2ll4P7FHBaEmisR5Wfc=";
   };
 
   # This corresponds to paths with package main - normally unneeded but consul
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     "connect/certgen"
   ];
 
-  vendorHash = "sha256-KPZzFrI9mhe152et9/VGamUCNMbpVlNF2c5VaPQWwz4=";
+  vendorHash = "sha256-vOqeucanPgA9/x+lspcpLV0g4ylhxZefMCKsNVRDB0w=";
 
   doCheck = false;
 
