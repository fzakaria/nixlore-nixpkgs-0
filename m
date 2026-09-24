From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr-node: 2.87.01 -> 2.94.02
Date: Thu, 24 Sep 2026 07:48:30 +0000
Message-ID: <566411.patch.c7567a8fe007@nixpkgs.nixlore.dev>
In-Reply-To: <566411@nixpkgs.nixlore.dev>
References: <566411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566411/commits/c7567a8fe00761345f2c448d5efe20c87411effb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tdarr/common.nix | 2 +-
 pkgs/tools/misc/tdarr/node.nix   | 8 ++++----
 pkgs/tools/misc/tdarr/server.nix | 8 ++++----
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
index 6553e00a016a..49eaa0ccc035 100644
--- a/pkgs/tools/misc/tdarr/common.nix
+++ b/pkgs/tools/misc/tdarr/common.nix
@@ -103,7 +103,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "2.87.01";
+  version = "2.94.02";
 
   src = fetchzip {
     url = "https://storage.tdarr.io/versions/${finalAttrs.version}/${platform}/${componentName}.zip";
diff --git a/pkgs/tools/misc/tdarr/node.nix b/pkgs/tools/misc/tdarr/node.nix
index 7be9a1f11a28..87928f335eb3 100644
--- a/pkgs/tools/misc/tdarr/node.nix
+++ b/pkgs/tools/misc/tdarr/node.nix
@@ -5,10 +5,10 @@ callPackage ./common.nix { } {
   component = "node";
 
   hashes = {
-    linux_x64 = "sha256-F7P0DZ4J10cgwbME1qcWYnJcMlcsALJ+z6u/eVTv5g0=";
-    linux_arm64 = "sha256-oKapd+SjpercZecXCjojbsjHem5oWxctycj/woD0Bwc=";
-    darwin_x64 = "sha256-RmRngSwtU5ZMlE8yPy+Am6DzMmuiFihbeIk1yn/85Gc=";
-    darwin_arm64 = "sha256-muqjEYYTDckM8FesRrE8rAxPOIzMyLcnXOSGcfKfw5Y=";
+    linux_x64 = "sha256-04p0cnGBk8QYkXrBvMuWp9zTj0TRKkoDgauM869uAQk=";
+    linux_arm64 = "sha256-uYSobyLhAF7yurEV5rZpvSZ1TeD7SyGuRB0xAcKAeGc=";
+    darwin_x64 = "sha256-DIQfv7/BOwi8mTzpawaN0EFHt6jB7SVVGs3KonndWPQ=";
+    darwin_arm64 = "sha256-n4oouS/+2KTCO5E+cy2NNnhF7UjlQ7YAqow9NFX3N2E=";
   };
 
   includeInPath = [ ccextractor ];
diff --git a/pkgs/tools/misc/tdarr/server.nix b/pkgs/tools/misc/tdarr/server.nix
index 6e2bb2390d7a..2d12ccadcee5 100644
--- a/pkgs/tools/misc/tdarr/server.nix
+++ b/pkgs/tools/misc/tdarr/server.nix
@@ -5,10 +5,10 @@ callPackage ./common.nix { } {
   component = "server";
 
   hashes = {
-    linux_x64 = "sha256-dAXcBPJ8wOxx4gg50mN6nEgUcDqEOn17eByX2FvphrQ=";
-    linux_arm64 = "sha256-MDDhkSmMTiOEezKpInR86TItkVnX20IKblUf2JUKnKg=";
-    darwin_x64 = "sha256-faCNm8eeJzQq3Doyac/vtmx80dOTaWVMIErgNwz77xk=";
-    darwin_arm64 = "sha256-NNEvCFZvPJFy6Elh7voeSe847bGVJpnOt/ac5nLEy7Y=";
+    linux_x64 = "sha256-Vk0KyrugzVF5WTezu0MJc8pe1HHkpd2g91UkPQCbyjQ=";
+    linux_arm64 = "sha256-ohUB4P0wftURBRNngYo8fs2jMgyxhIraAwWUXlvMYc4=";
+    darwin_x64 = "sha256-jpiKm5ffCZRU9Gn2XsHg75PI1CkJSddta6TzS16mfbg=";
+    darwin_arm64 = "sha256-DCK+ShzOUUkc76F3V66rHN658yqvuxSNUSl8fkfx3mc=";
   };
 
   includeInPath = [ ccextractor ];
