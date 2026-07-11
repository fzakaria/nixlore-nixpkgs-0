From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] drawterm: 0-unstable-2026-06-27 -> 0-unstable-2026-07-18
Date: Sat, 11 Jul 2026 06:00:12 +0000
Message-ID: <540634.patch.e5947cc4751d@nixpkgs.nixlore.dev>
In-Reply-To: <540634@nixpkgs.nixlore.dev>
References: <540634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540634/commits/e5947cc4751db2943d214cdc1ee707785c65b58a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index c5b7a32b5324..f99a563dbf95 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-06-27";
+  version = "0-unstable-2026-07-18";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "a3b107c7356e034b95e83cdf40b367d68f1dc204";
-    hash = "sha256-z0V3TM34yRpHYznQsniwyuxtVD2TtqgwIbEZTltxQ+o=";
+    rev = "4c336be61aa3d844ec2fdaa317f1d77d30eb876f";
+    hash = "sha256-KFjLVyEEFSnYeKifp1YnoxWPlySSLicnhC703T0zmxA=";
   };
 
   enableParallelBuilding = true;
