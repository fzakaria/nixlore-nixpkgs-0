From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwq: 0.1.1 -> 0.1.2
Date: Fri, 02 Oct 2026 20:40:20 +0000
Message-ID: <569574.patch.f0fbc3e5a5ee@nixpkgs.nixlore.dev>
In-Reply-To: <569574@nixpkgs.nixlore.dev>
References: <569574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569574/commits/f0fbc3e5a5ee23f4aca197ffc33fb99b90d65f00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
index 9ad31c002b9d..a205f5476481 100644
--- a/pkgs/by-name/gw/gwq/package.nix
+++ b/pkgs/by-name/gw/gwq/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gwq";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "d-kuro";
     repo = "gwq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MfCYFbODWnfPxx+6sLlcMT6tqghgILHB13+ccYqVjBA=";
+    hash = "sha256-X1qkQUEhBqhMvdStN2YMj7nmqHWpO//y6afrBdAmVUI=";
   };
 
   vendorHash = "sha256-4K01Xf1EXl/NVX1loQ76l1bW8QglBAQdvlZSo7J4NPI=";
