From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2026-06-06 -> 0-unstable-2026-06-27
Date: Tue, 23 Jun 2026 13:16:11 +0000
Message-ID: <534581.patch.769cd5a55368@nixpkgs.nixlore.dev>
In-Reply-To: <534581@nixpkgs.nixlore.dev>
References: <534581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534581/commits/769cd5a5536843498013a42e52980abb8cfed4e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 9c11d57015bf..c5b7a32b5324 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-06-06";
+  version = "0-unstable-2026-06-27";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "3fdee4c284c98c84a85b2c9101aab7bbebf3dfbf";
-    hash = "sha256-GUc69wONBOtVKjIJu+zgsUdUADWXUJlh3Fl7W0Ub99k=";
+    rev = "a3b107c7356e034b95e83cdf40b367d68f1dc204";
+    hash = "sha256-z0V3TM34yRpHYznQsniwyuxtVD2TtqgwIbEZTltxQ+o=";
   };
 
   enableParallelBuilding = true;
