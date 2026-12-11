From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfcpsim: 1.5.11 -> 1.5.12
Date: Fri, 11 Dec 2026 05:35:14 +0000
Message-ID: <600634.patch.e9779895ac1d@nixpkgs.nixlore.dev>
In-Reply-To: <600634@nixpkgs.nixlore.dev>
References: <600634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600634/commits/e9779895ac1dda084bfbcebca32eb7d6cc823241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211053514.vK2wZGZk7U19RuWqqI8Lg43u3MOAoITpya2EHDZdfwk@z>

---
 pkgs/by-name/pf/pfcpsim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pf/pfcpsim/package.nix b/pkgs/by-name/pf/pfcpsim/package.nix
index 4809f0064383..3b9eb00edc57 100644
--- a/pkgs/by-name/pf/pfcpsim/package.nix
+++ b/pkgs/by-name/pf/pfcpsim/package.nix
@@ -5,17 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pfcpsim";
-  version = "1.5.11";
+  version = "1.5.12";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "omec-project";
     repo = "pfcpsim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ul/HZ0nTk8AY2Mn5Or/SiZA8X+9NhsggPRi/NN38xGo=";
+    hash = "sha256-hJwVH7FOwww23hSxCkWO8Qx8u7Q2PhaZuiBqPRjbfa4=";
   };
 
-  vendorHash = "sha256-PX07kWzVX/ndwHoBhD2TOGo3BnIozo0zpqVlDB7RYas=";
+  vendorHash = "sha256-eLjMbCudTPbkZBsha/1Dhk4Ih0ixJJrtrUQ52RjTWAI=";
 
   # Fuzzing cannot be performed without user plane function (upf)
   checkFlags = [ "-skip=^Fuzz$" ];
