From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw88: 0-unstable-2025-11-30 -> 0-unstable-2025-12-28
Date: Fri, 19 Dec 2025 08:46:30 +0000
Message-ID: <472302.patch.06e31bef161d@nixpkgs.nixlore.dev>
In-Reply-To: <472302@nixpkgs.nixlore.dev>
References: <472302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472302/commits/06e31bef161d681a7dfedbc6031bf5d41070e0b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtw88/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index 4eb1dede5df4..d3f8d6cea807 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw88";
-  version = "0-unstable-2025-11-30";
+  version = "0-unstable-2025-12-28";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
     repo = "rtw88";
-    rev = "3309c45c283cbd996e1e05eeddf90c4fa589b90b";
-    hash = "sha256-AtDAzguL71hvgh/xvbBKWmza05n2D5Q+W3YkHQXdup8=";
+    rev = "2dd31d98c8a26e156f06bbcfb7a957fb452e2f83";
+    hash = "sha256-vqOBRfbzMtQ27T9Bmeop8KDw7c83scM4c/n3VjKKHSI=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
