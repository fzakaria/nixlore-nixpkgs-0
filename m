From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] docker-compose: 5.6.0 -> 5.6.1
Date: Sat, 07 Nov 2026 17:48:26 +0000
Message-ID: <584605.patch.278bb07ff7e6@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/278bb07ff7e6dde49791247cbaf7f40da5146f9c
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4912629cee86476cccdaa1043a37e197bfe0ed1)
---
 pkgs/by-name/do/docker-compose/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
index 95760ef99c77..82186564908b 100644
--- a/pkgs/by-name/do/docker-compose/package.nix
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -7,14 +7,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "docker-compose";
-  version = "5.6.0";
+  version = "5.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yhaJA7dxNMLt0Bo7Hv6lo/FXpOoOcgs8hNLU+pM1C1w=";
+    hash = "sha256-ytWNGOs7tWDEFXBU0OuldyCHM0Qr+1PKbYc9hYe9w10=";
   };
 
   vendorHash = "sha256-ErD+4a2U+Zl+egI1O3sjXetfKGCw9xbZ+w8MRyttK3o=";
