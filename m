From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] librechat: remove unneded makeCacheWritable
Date: Sat, 07 Mar 2026 20:36:44 +0000
Message-ID: <497688.patch.da5b151f79b4@nixpkgs.nixlore.dev>
In-Reply-To: <497688@nixpkgs.nixlore.dev>
References: <497688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497688/commits/da5b151f79b40385006060781f266a6b7e19a912
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librechat/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index c12d63739ca8..ff9088cdf25b 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -54,9 +54,6 @@ buildNpmPackage rec {
     vips
   ];
 
-  # required for sharp
-  makeCacheWritable = true;
-
   npmBuildScript = "frontend";
   npmPruneFlags = [ "--production" ];
 
