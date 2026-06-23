From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heimdall-proxy: 0.17.13 -> 0.17.14
Date: Tue, 23 Jun 2026 13:32:33 +0000
Message-ID: <534587.patch.f0baf4fd5fdc@nixpkgs.nixlore.dev>
In-Reply-To: <534587@nixpkgs.nixlore.dev>
References: <534587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534587/commits/f0baf4fd5fdc1dd2a253b83724acc7e180154db2
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64381b15766f2f5d3f7f4df365f3c26052d33bcf)
---
 pkgs/by-name/he/heimdall-proxy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
index 53d16ea56497..2eb56cb8ec48 100644
--- a/pkgs/by-name/he/heimdall-proxy/package.nix
+++ b/pkgs/by-name/he/heimdall-proxy/package.nix
@@ -1,12 +1,12 @@
 {
   fetchFromGitHub,
-  buildGoModule,
+  buildGo126Module,
   lib,
 }:
 let
-  version = "0.17.2";
+  version = "0.17.14";
 in
-buildGoModule {
+buildGo126Module {
   pname = "heimdall-proxy";
 
   inherit version;
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "dadrus";
     repo = "heimdall";
     tag = "v${version}";
-    hash = "sha256-mSjxcf7Sbj6IVtO3ShVe/nrZgE+cJlx6JvOZ23WM7zQ=";
+    hash = "sha256-q7V5RT1Q+0ERvyQ8wD63C8NMkgoPHBFMuogXZItVdKw=";
   };
 
-  vendorHash = "sha256-3DOuDZh1rLuBaNnEJTDw/DXtEv8jhPk4kq2dvX4Scp0=";
+  vendorHash = "sha256-AholpbV7FTD6HutOFlO7YSATv/0fsGHyKrpINMCuegw=";
 
   tags = [ "sqlite" ];
 
