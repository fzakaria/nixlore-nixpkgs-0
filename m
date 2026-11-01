From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gqlgen: 0.17.97 -> 0.17.98
Date: Sun, 01 Nov 2026 23:53:07 +0000
Message-ID: <582010.patch.593a0ece34d2@nixpkgs.nixlore.dev>
In-Reply-To: <582010@nixpkgs.nixlore.dev>
References: <582010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582010/commits/593a0ece34d2795436f064be50e71980a780c2b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gq/gqlgen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gq/gqlgen/package.nix b/pkgs/by-name/gq/gqlgen/package.nix
index 58bc4b8f749e..f7bab43d14a5 100644
--- a/pkgs/by-name/gq/gqlgen/package.nix
+++ b/pkgs/by-name/gq/gqlgen/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.17.97";
+  version = "0.17.98";
 in
 buildGoModule {
   pname = "gqlgen";
@@ -16,10 +16,10 @@ buildGoModule {
     owner = "99designs";
     repo = "gqlgen";
     tag = "v${version}";
-    hash = "sha256-L9eaSAi1HOhJTqEBG47nPFuOvZm7kAFHnPI7OQPtzfo=";
+    hash = "sha256-GdsuSR4rY83ZPlYIq/ZSAdJbCVur2hpCN+mxSA4b0Ks=";
   };
 
-  vendorHash = "sha256-9r/cM4YLGgE0ogXRaTbUgBGCbYdoLRr/5mGc4MCbeKg=";
+  vendorHash = "sha256-Nrn/0PTyxP4Y0zW3SjIvqyJ8U392uFzE6RMe/OYDybQ=";
 
   subPackages = [ "." ];
 
