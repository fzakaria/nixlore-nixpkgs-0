From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: 2026.7.1343.0 -> 2026.8.2110.0
Date: Wed, 14 Oct 2026 13:41:18 +0000
Message-ID: <574012.patch.d240f00d0c02@nixpkgs.nixlore.dev>
In-Reply-To: <574012@nixpkgs.nixlore.dev>
References: <574012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574012/commits/d240f00d0c02a3c66a3bcb20a7c35bbb110cf86e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index f4028750a539..467e80fc00ae 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -27,21 +27,21 @@
 }:
 
 let
-  version = "2026.7.1343.0";
+  version = "2026.8.2110.0";
   sources = {
     x86_64-linux = fetchurl {
       name = "cloudflare-warp_${version}_amd64.deb";
       url = "https://downloads.cloudflareclient.com/v1/download/noble-intel/version/${version}";
-      hash = "sha256-C0u01lhECaHPBDHPIc+yOlDYyHepwCBzJxEaHAV7EF4=";
+      hash = "sha256-Nj9wOvfuNUzxMr7NQqdFDgMIzS8qS1/hr8wDEdLRJc0=";
     };
     aarch64-linux = fetchurl {
       name = "cloudflare-warp_${version}_arm64.deb";
       url = "https://downloads.cloudflareclient.com/v1/download/noble-arm/version/${version}";
-      hash = "sha256-NT9VUPzTn7dTKyCn+0v81ekN9EKhzeojR2P096amQTQ=";
+      hash = "sha256-9JWZQlf+KVaVWlrTCLxM+ha5hB/W1a62B3XA0wKipAE=";
     };
     aarch64-darwin = fetchurl {
       url = "https://downloads.cloudflareclient.com/v1/download/macos/version/${version}";
-      hash = "sha256-tmUwWC8ejsE2bNhFkMBr5SzCnXLOux+wh3nZ9BBDKd4=";
+      hash = "sha256-zGVDlO0W09DjkF6qMtwtfZfR3g0p9FWXIIewpneViOc=";
     };
   };
 in
