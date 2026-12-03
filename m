From: "nemonical" <admin@nemonical.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyphanet: 1506 -> 1507
Date: Thu, 03 Dec 2026 23:10:12 +0000
Message-ID: <597251.patch.605321955e9b@nixpkgs.nixlore.dev>
In-Reply-To: <597251@nixpkgs.nixlore.dev>
References: <597251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597251/commits/605321955e9b0006e26d51236d6e9d8d8e15eaee
X-GitHub-Login: nemonical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just bump the version of hyphanet to the latest available build
---
 pkgs/by-name/hy/hyphanet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyphanet/package.nix b/pkgs/by-name/hy/hyphanet/package.nix
index 4e05bb32cd3e..6c281ee8bc9c 100644
--- a/pkgs/by-name/hy/hyphanet/package.nix
+++ b/pkgs/by-name/hy/hyphanet/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "1506";
+  version = "1507";
   gradle = gradle_8;
   jdk = jdk_headless;
 
