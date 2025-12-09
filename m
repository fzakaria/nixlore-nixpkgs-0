From: "anntnzrb" <anntnzrb@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aardvark-dns: 1.16.0 -> 1.17.0
Date: Tue, 09 Dec 2025 21:32:19 +0000
Message-ID: <469407.patch.c18e808e6cf4@nixpkgs.nixlore.dev>
In-Reply-To: <469407@nixpkgs.nixlore.dev>
References: <469407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469407/commits/c18e808e6cf4048cb205c1503a6c4226ba74fe23
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containers/aardvark-dns/releases/tag/v1.17.0
---
 pkgs/by-name/aa/aardvark-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aa/aardvark-dns/package.nix b/pkgs/by-name/aa/aardvark-dns/package.nix
index 383e62b678a3..7186ac3397b2 100644
--- a/pkgs/by-name/aa/aardvark-dns/package.nix
+++ b/pkgs/by-name/aa/aardvark-dns/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "aardvark-dns";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "aardvark-dns";
     tag = "v${version}";
-    hash = "sha256-mC+PP5sXt2O0CgxxyzS2WjtQe0RjuKNCamrjRY7qBP8=";
+    hash = "sha256-NJ1ViJpN6fBO9U1RkCkqyr6JXiHa5zX1BQAGGqKWVYY=";
   };
 
-  cargoHash = "sha256-e/VxQgpTOS4snM78BewvloWap9cU+Vzlahlr00BWmVY=";
+  cargoHash = "sha256-rQQ+Y7uWsjGSp6CeIs794/mGPceJ31OTxAmRonP1WL0=";
 
   passthru.tests = { inherit (nixosTests) podman; };
 
