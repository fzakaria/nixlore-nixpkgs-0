From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librime-octagram: 0-unstable-2026-07-11 -> 0-unstable-2026-08-31
Date: Sun, 25 Oct 2026 05:34:38 +0000
Message-ID: <578633.patch.9cd142462808@nixpkgs.nixlore.dev>
In-Reply-To: <578633@nixpkgs.nixlore.dev>
References: <578633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578633/commits/9cd14246280832e4c8282864daf5463a9f00d279
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-octagram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-octagram/package.nix b/pkgs/by-name/li/librime-octagram/package.nix
index 4df378a3f315..b805126f855a 100644
--- a/pkgs/by-name/li/librime-octagram/package.nix
+++ b/pkgs/by-name/li/librime-octagram/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-octagram";
-  version = "0-unstable-2026-07-11";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "lotem";
     repo = "librime-octagram";
-    rev = "c030e30e4df01a806841b64a438b55ec7b617b1f";
-    hash = "sha256-kjUsG9Qm29nBYl/G/7FvHKirOq298scKFmaXtZfrcss=";
+    rev = "57d18b9f58e5284bd891d559f6bdd16cf60341e9";
+    hash = "sha256-nQA8u0iqioLBM2rA57NPd7TOS49aHQl+mHKfu0sRwhY=";
   };
 
   installPhase = ''
