From: "rayanpiro" <rubensangria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-warp: 2026.8.2110.0 -> 2026.8.2115.0
Date: Fri, 23 Oct 2026 12:49:17 +0000
Message-ID: <577840.patch.d0fdd02155a2@nixpkgs.nixlore.dev>
In-Reply-To: <577840@nixpkgs.nixlore.dev>
References: <577840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577840/commits/d0fdd02155a254227dce86380a58a4bf94f1e56f
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
