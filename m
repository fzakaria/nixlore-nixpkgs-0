From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2026-07-18 -> 0-unstable-2026-08-15
Date: Sun, 16 Aug 2026 04:50:08 +0000
Message-ID: <553209.patch.819fd685b4ae@nixpkgs.nixlore.dev>
In-Reply-To: <553209@nixpkgs.nixlore.dev>
References: <553209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553209/commits/819fd685b4ae443778320c1d454db78bbb050b44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 41305ef3a9e1..3564df4cee60 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-07-18";
+  version = "0-unstable-2026-08-15";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "4c336be61aa3d844ec2fdaa317f1d77d30eb876f";
-    hash = "sha256-KFjLVyEEFSnYeKifp1YnoxWPlySSLicnhC703T0zmxA=";
+    rev = "45ab4d2ce7fd2443ad7264bd0ce14bf294d8b9e6";
+    hash = "sha256-orsBajeHXW/ANpdemE1HzQaa602B4mpGrVt3QdbqCR0=";
   };
 
   enableParallelBuilding = true;
