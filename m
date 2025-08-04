From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjobs: 20250209 -> 20250529
Date: Mon, 04 Aug 2025 12:46:52 +0000
Message-ID: <430913.patch.1a8e00bbe5da@nixpkgs.nixlore.dev>
In-Reply-To: <430913@nixpkgs.nixlore.dev>
References: <430913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430913/commits/1a8e00bbe5da569d0ba3dcd471d7b78ac7a39a60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xj/xjobs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xj/xjobs/package.nix b/pkgs/by-name/xj/xjobs/package.nix
index a86476ef280e..e48d8832478c 100644
--- a/pkgs/by-name/xj/xjobs/package.nix
+++ b/pkgs/by-name/xj/xjobs/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xjobs";
-  version = "20250209";
+  version = "20250529";
 
   src = fetchurl {
     url = "mirror://sourceforge//xjobs/files/xjobs-${finalAttrs.version}.tgz";
-    hash = "sha256-I7Vu7NunJEE4ioLap+GPnqIG2jfzSx6Wj2dOQmb9vuk=";
+    hash = "sha256-HR7kqx9N5fn8JMKFK0ierAwrCFlkqKo2S/mxQW9UE44=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
