From: "Patrick Vickery" <167798809+pvickery-ParamountCommerce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: 2026.8.2110.0 -> 2026.8.2115.0
Date: Wed, 21 Oct 2026 18:49:40 +0000
Message-ID: <576948.patch.9ecfb6583149@nixpkgs.nixlore.dev>
In-Reply-To: <576948@nixpkgs.nixlore.dev>
References: <576948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576948/commits/9ecfb65831493ead9b982b3cf32411f961261c09
X-GitHub-Login: pvickery-ParamountCommerce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cloudflare/cloudflare-docs/blob/production/src/content/warp-releases/linux/ga/2026.8.2115.0.yaml

Assisted-by: opencode (deepseek-v4-pro)
---
 pkgs/by-name/cl/cloudflare-warp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
index 467e80fc00ae..d103ff4ff30f 100644
--- a/pkgs/by-name/cl/cloudflare-warp/package.nix
+++ b/pkgs/by-name/cl/cloudflare-warp/package.nix
@@ -27,21 +27,21 @@
 }:
 
 let
-  version = "2026.8.2110.0";
+  version = "2026.8.2115.0";
   sources = {
     x86_64-linux = fetchurl {
       name = "cloudflare-warp_${version}_amd64.deb";
       url = "https://downloads.cloudflareclient.com/v1/download/noble-intel/version/${version}";
-      hash = "sha256-Nj9wOvfuNUzxMr7NQqdFDgMIzS8qS1/hr8wDEdLRJc0=";
+      hash = "sha256-AgkQeGDDxoUamrj9A2kBIaPeoxmbCE+Bl2IAcsZxzWg=";
     };
     aarch64-linux = fetchurl {
       name = "cloudflare-warp_${version}_arm64.deb";
       url = "https://downloads.cloudflareclient.com/v1/download/noble-arm/version/${version}";
-      hash = "sha256-9JWZQlf+KVaVWlrTCLxM+ha5hB/W1a62B3XA0wKipAE=";
+      hash = "sha256-5UiONZYdZpieag9ZGnTUgTbCP0UNyn020tVCa2Op7uI=";
     };
     aarch64-darwin = fetchurl {
       url = "https://downloads.cloudflareclient.com/v1/download/macos/version/${version}";
-      hash = "sha256-zGVDlO0W09DjkF6qMtwtfZfR3g0p9FWXIIewpneViOc=";
+      hash = "sha256-G4HFEumsH6KMY/KP8DHSJExqI/2MjVAPrhTziTj66l0=";
     };
   };
 in
