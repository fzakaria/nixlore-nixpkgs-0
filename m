From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2026-05-26 -> 0-unstable-2026-06-06
Date: Sun, 14 Jun 2026 18:35:59 +0000
Message-ID: <531743.patch.887c92037cff@nixpkgs.nixlore.dev>
In-Reply-To: <531743@nixpkgs.nixlore.dev>
References: <531743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531743/commits/887c92037cff38470e37b0de92c3a691fd2b6261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 58e89e83ca24..9c11d57015bf 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-05-26";
+  version = "0-unstable-2026-06-06";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "0385fd3dc0343c4c882096c60558b01f61260736";
-    hash = "sha256-OiGliIVMUpFaNkMn15qaYdBsU429Q0RUw68lqTOu880=";
+    rev = "3fdee4c284c98c84a85b2c9101aab7bbebf3dfbf";
+    hash = "sha256-GUc69wONBOtVKjIJu+zgsUdUADWXUJlh3Fl7W0Ub99k=";
   };
 
   enableParallelBuilding = true;
