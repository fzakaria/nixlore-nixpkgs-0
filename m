From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podlet: 0.3.1 -> 0.3.2
Date: Mon, 18 May 2026 19:57:53 +0000
Message-ID: <521694.patch.83cb00b16452@nixpkgs.nixlore.dev>
In-Reply-To: <521694@nixpkgs.nixlore.dev>
References: <521694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521694/commits/83cb00b1645274119821ce1c12400083481719c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podlet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/podlet/package.nix b/pkgs/by-name/po/podlet/package.nix
index 2c8a0846f813..474a2e2104f6 100644
--- a/pkgs/by-name/po/podlet/package.nix
+++ b/pkgs/by-name/po/podlet/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "podlet";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podlet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9hZ0JggtLgLpWQXTCNI4+loyGIzh2l9pbrCjI41hNuA=";
+    hash = "sha256-tKgeNVUFjwll4hZHKYJoHpHI0pM4e0ovAaicQj41AHY=";
   };
 
-  cargoHash = "sha256-WYOddpFgD41TpkBXWbzSarfIWRIBR9W+RwkZczkn0sQ=";
+  cargoHash = "sha256-qV8/HPqQ5/2fiV6BCRQBTW0E3W+LNZsp5wrFuK61+dQ=";
 
   meta = {
     description = "Generate Podman Quadlet files from a Podman command, compose file, or existing object";
