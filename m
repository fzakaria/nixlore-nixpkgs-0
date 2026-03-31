From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] librechat: remove unneded makeCacheWritable
Date: Tue, 31 Mar 2026 14:10:16 +0000
Message-ID: <505363.patch.de37e9621158@nixpkgs.nixlore.dev>
In-Reply-To: <505363@nixpkgs.nixlore.dev>
References: <505363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505363/commits/de37e962115893d6fe336547c016fb1d744d4375
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da5b151f79b40385006060781f266a6b7e19a912)
---
 pkgs/by-name/li/librechat/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index b8856aa274a1..dbd1e50b25d7 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -49,9 +49,6 @@ buildNpmPackage rec {
     vips
   ];
 
-  # required for sharp
-  makeCacheWritable = true;
-
   npmBuildScript = "frontend";
   npmPruneFlags = [ "--production" ];
 
