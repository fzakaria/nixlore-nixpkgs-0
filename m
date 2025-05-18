From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvmetcfg: 0.1.0 -> 0.2.0
Date: Sun, 18 May 2025 04:56:05 +0000
Message-ID: <408246.patch.11078c9ccbd5@nixpkgs.nixlore.dev>
In-Reply-To: <408246@nixpkgs.nixlore.dev>
References: <408246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408246/commits/11078c9ccbd594f15cec02e640474dd55a756418
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvmetcfg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nv/nvmetcfg/package.nix b/pkgs/by-name/nv/nvmetcfg/package.nix
index 3de6a040a0fc..9738ecc552b5 100644
--- a/pkgs/by-name/nv/nvmetcfg/package.nix
+++ b/pkgs/by-name/nv/nvmetcfg/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nvmetcfg";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "vifino";
     repo = "nvmetcfg";
     rev = "v${version}";
-    hash = "sha256-LoQTcHM6czzQ5ZwXcklFXf/7WlRsoJTF61UhQ56aleQ=";
+    hash = "sha256-u8V+mhVegv9X7LDRXfC9IVTBLh+96oLRzmsIuTJu6PI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-c/6tz68ZI42RgD2N4WZI3nzFo2J5gjk8UoPlelQaxIo=";
+  cargoHash = "sha256-h45DRNUw6LfVvEB848oab++r0gP+gzuvneh1XjVtpgM=";
 
   passthru.tests = {
     inherit (nixosTests) nvmetcfg;
