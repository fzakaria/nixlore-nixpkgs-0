From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.amneziawg: 1.0.20240711 -> 1.0.20251009
Date: Sun, 12 Oct 2025 13:47:46 +0000
Message-ID: <451349.patch.727d39ffba0e@nixpkgs.nixlore.dev>
In-Reply-To: <451349@nixpkgs.nixlore.dev>
References: <451349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451349/commits/727d39ffba0e71062dee3570b1f677c141e711f1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/compare/v1.0.20240711...v1.0.20251009
---
 pkgs/os-specific/linux/amneziawg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index 1f60be0fb0fb..cb64a8bc7772 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amneziawg";
-  version = "1.0.20240711";
+  version = "1.0.20251009";
 
   src = fetchFromGitHub {
     owner = "amnezia-vpn";
     repo = "amneziawg-linux-kernel-module";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WOcBTxetVz2Sr62c+2aGNyohG2ydi+R+az+4qHbKprI=";
+    hash = "sha256-OcMlwXOwjxLqHkAQHSwDigK6wuOFCSzoE5spVwybN1M=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
