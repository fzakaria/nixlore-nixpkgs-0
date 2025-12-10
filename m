From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: 0.16.2 -> 0.16.3
Date: Wed, 10 Dec 2025 05:48:12 +0000
Message-ID: <469507.patch.63bb339ed2d6@nixpkgs.nixlore.dev>
In-Reply-To: <469507@nixpkgs.nixlore.dev>
References: <469507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469507/commits/63bb339ed2d6c31b9add079328fb7b24b91a5a74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate/releases/tag/v0.16.3
https://github.com/blakeblackshear/frigate/security/advisories/GHSA-vg28-83rp-8xx4

Fixes; GHSA-vg28-83rp-8xx4
---
 pkgs/by-name/fr/frigate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 56dc274ae585..9e969d466575 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -13,14 +13,14 @@
 }:
 
 let
-  version = "0.16.2";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     name = "frigate-${version}-source";
     owner = "blakeblackshear";
     repo = "frigate";
     tag = "v${version}";
-    hash = "sha256-8Lm4iLRdMqgZvy24WS1SOkbj855c2t9yg8n91WMg5Fg=";
+    hash = "sha256-gbEUmo28vjYsfIlHSBaLTUh9kK5rM17hkfKBQ9KhiBU=";
   };
 
   frigate-web = callPackage ./web.nix {
