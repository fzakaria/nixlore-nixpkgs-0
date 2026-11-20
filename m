From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-utils: 1.11.1 -> 1.12.0
Date: Fri, 20 Nov 2026 23:00:28 +0000
Message-ID: <591058.patch.60f5b1c2cf06@nixpkgs.nixlore.dev>
In-Reply-To: <591058@nixpkgs.nixlore.dev>
References: <591058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591058/commits/60f5b1c2cf068f17327c7f9e5195a5e606ae7a72
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sjourdois/wlr-utils/blob/v1.12.0/CHANGELOG.md
---
 pkgs/by-name/wl/wlr-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-utils/package.nix b/pkgs/by-name/wl/wlr-utils/package.nix
index 43178b4f9f7e..be3585657b3c 100644
--- a/pkgs/by-name/wl/wlr-utils/package.nix
+++ b/pkgs/by-name/wl/wlr-utils/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wlr-utils";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "sjourdois";
     repo = "wlr-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AVlZpmUA73UcZjLALHKEz+AhGP6MwqmHgAdamENosTE=";
+    hash = "sha256-J2PoWq6FHbiyk9c826V67T7bn5h4dYmN8wQGC/t1GiM=";
   };
 
-  cargoHash = "sha256-NaBFMTTlgEkiVtWbHQCuNUmmCPLZc7088AsTwbzSG5o=";
+  cargoHash = "sha256-LZ5tIZa4EcPqLwXHOmR/iyCVUsnd/u/SDIYIn8CAles=";
 
   nativeBuildInputs = [
     pkg-config
