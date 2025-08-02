From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flex-ncat: 0.5-2025031901 -> 0.6-20250801.0
Date: Sat, 02 Aug 2025 11:46:50 +0000
Message-ID: <430349.patch.162645e9c436@nixpkgs.nixlore.dev>
In-Reply-To: <430349@nixpkgs.nixlore.dev>
References: <430349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430349/commits/162645e9c4369546f05d311f0fce613a2db5b826
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flex-ncat/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flex-ncat/package.nix b/pkgs/by-name/fl/flex-ncat/package.nix
index 7e6abf1edeb2..ef1db211d8ea 100644
--- a/pkgs/by-name/fl/flex-ncat/package.nix
+++ b/pkgs/by-name/fl/flex-ncat/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "flex-ncat";
-  version = "0.5-2025031901";
+  version = "0.6-20250801.0";
 
   src = fetchFromGitHub {
     owner = "kc2g-flex-tools";
     repo = "nCAT";
-    rev = "v${version}";
-    hash = "sha256-hbsrs9lgpxNqG8mmXsft01LmpX4dBpl1ncpdTWBgrUQ=";
+    tag = "v${version}";
+    hash = "sha256-l+A7PlckZFGwibMU5QelMzANP1WS5WPApOnQV0P+SGw=";
   };
 
-  vendorHash = "sha256-RqQMCP9rmdTG5AXLXkIQz0vE7qF+3RZ1BDdVRYoHHQs=";
+  vendorHash = "sha256-daMeYk64xzDPIyZl7SdXaQbu2Dvdw/yVV87/8Agvxk0=";
 
   passthru.updateScript = nix-update-script { };
 
