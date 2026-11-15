From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: 12.6.1 -> 12.7.0
Date: Sun, 15 Nov 2026 21:37:54 +0000
Message-ID: <588764.patch.307d1de2a514@nixpkgs.nixlore.dev>
In-Reply-To: <588764@nixpkgs.nixlore.dev>
References: <588764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588764/commits/307d1de2a514f6737f0d23a978c430015b46cd2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 6211662f2d29..7af7e8e53634 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -56,19 +56,19 @@
 
 let
   pname = "gitkraken";
-  version = "12.6.1";
+  version = "12.7.0";
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchzip {
       url = "https://api.gitkraken.dev/releases/production/linux/x64/${version}/gitkraken-amd64.tar.gz";
-      hash = "sha256-cwywSlQuDrD6XT6hGESk3PHvu1iiFXtNH5byKeSz3Ds=";
+      hash = "sha256-KWNRhogKmjMmxVmXx9SnN+1OsZA9cZB1d9a86YRSi2c=";
     };
 
     aarch64-darwin = fetchzip {
       url = "https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip";
-      hash = "sha256-85/4Tp2VVfxoq9QjW8uXLuOIkAA9MtWh0IRcy/IcKdg=";
+      hash = "sha256-rTUYR8BFJ/BLaUbqVYbSseLNoyaunajwGJUbROF47EE=";
     };
   };
 
