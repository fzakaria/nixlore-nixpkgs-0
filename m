From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 3.4.4 -> 3.5.0
Date: Sat, 26 Jul 2025 19:17:30 +0000
Message-ID: <428667.patch.7b787be4ec86@nixpkgs.nixlore.dev>
In-Reply-To: <428667@nixpkgs.nixlore.dev>
References: <428667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428667/commits/7b787be4ec86ec6e0a75e0f10ec19e218bf5d8e4
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/traefik/traefik/releases/tag/v3.5.0
---
 pkgs/by-name/tr/traefik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index ab792f8f5b3e..4cd7576c6730 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -8,16 +8,16 @@
 
 buildGo124Module (finalAttrs: {
   pname = "traefik";
-  version = "3.4.4";
+  version = "3.5.0";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${finalAttrs.version}/traefik-v${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-v9czTMaNcl4Aov6w4+CAM6YQoyIEy90eBfwrnmQVmgQ=";
+    hash = "sha256-xsTf6DASRUlV1dJooZQjIBmdtdeLYZwVTvznZ7LxoZ4=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-y0RibDQF+iG3HCX2FkEqxxn8bsC7zc4rQyRyq8oRgQM=";
+  vendorHash = "sha256-rs68UCXzi4JfZqdJpr4kPqmpfZU4CIC8AK2YCXy0i14=";
 
   subPackages = [ "cmd/traefik" ];
 
