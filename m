From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2026-08-15 -> 0-unstable-2026-10-01
Date: Fri, 04 Sep 2026 07:13:45 +0000
Message-ID: <559769.patch.3299ca153ebc@nixpkgs.nixlore.dev>
In-Reply-To: <559769@nixpkgs.nixlore.dev>
References: <559769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559769/commits/3299ca153ebc2d83b14814aa961005602c95934b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 3564df4cee60..35457f03b02d 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-08-15";
+  version = "0-unstable-2026-10-01";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "45ab4d2ce7fd2443ad7264bd0ce14bf294d8b9e6";
-    hash = "sha256-orsBajeHXW/ANpdemE1HzQaa602B4mpGrVt3QdbqCR0=";
+    rev = "5109190b17d47a4ce5ae8faa84276b0a710b611a";
+    hash = "sha256-GIl9bWj7nJzJwu8WlglGdtZlaQsRNrUwiCf+UMKkPOk=";
   };
 
   enableParallelBuilding = true;
