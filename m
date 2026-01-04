From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hujsonfmt: 0-unstable-2022-12-23 -> 0-unstable-2025-06-05
Date: Sun, 04 Jan 2026 16:21:41 +0000
Message-ID: <476890.patch.85f9e9d96ffa@nixpkgs.nixlore.dev>
In-Reply-To: <476890@nixpkgs.nixlore.dev>
References: <476890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476890/commits/85f9e9d96ffa1662d33d3a01c391ccadbbeb324e
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hujsonfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hujsonfmt/package.nix b/pkgs/by-name/hu/hujsonfmt/package.nix
index ca4b54453e38..1d34ef696e84 100644
--- a/pkgs/by-name/hu/hujsonfmt/package.nix
+++ b/pkgs/by-name/hu/hujsonfmt/package.nix
@@ -9,13 +9,13 @@ let
 in
 buildGoModule {
   pname = "hujsonfmt";
-  version = "0-unstable-2022-12-23";
+  version = "0-unstable-2025-06-05";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "hujson";
-    rev = "20486734a56a3455c47994bf4942974d6f9969a0";
-    hash = "sha256-j2HRs5zZ0jTIqWIRhHheO9eaGzMMkNuKXuhboq9KpB4=";
+    rev = "992244df8c5ad853c10f498549e0eab54e515d13";
+    hash = "sha256-5lEvWiCxU+5oKbBon8EvBUON9WtxDausRVFU1+q2TZE=";
   };
 
   proxyVendor = true;
