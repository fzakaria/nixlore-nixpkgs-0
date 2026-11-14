From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelfUnstable: 0.19.2-unstable-2026-10-20 -> 0.19.3-unstable-2026-10-30
Date: Sat, 14 Nov 2026 11:32:54 +0000
Message-ID: <588093.patch.ddf160d98514@nixpkgs.nixlore.dev>
In-Reply-To: <588093@nixpkgs.nixlore.dev>
References: <588093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588093/commits/ddf160d98514924f74022d6d58a09eba0e7fd938
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index 70efeeaa7ffc..86ca9e8475e9 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "patchelf";
-  version = "0.19.2-unstable-2026-10-20";
+  version = "0.19.3-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "patchelf";
-    rev = "3e996dbef1fa0658012f8dd290bddcf0302acade";
-    hash = "sha256-+c7LIYKu0pYnG7h1dsEIDs6l4+91Vh/oDrSDARdBK3o=";
+    rev = "2b4b49d36b62690860414dd127f567be4f1f3208";
+    hash = "sha256-jeHuH5wi8yEs148ApY636xkVhp4jT5tRZHTluW4AQtY=";
   };
 
   # Drop test that fails on musl (?)
