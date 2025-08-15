From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-ninja: 0.2.0.2-unstable-2025-07-25 -> 0.2.0.2-unstable-2025-08-07
Date: Fri, 15 Aug 2025 04:17:28 +0000
Message-ID: <433884.patch.1fe18963edaa@nixpkgs.nixlore.dev>
In-Reply-To: <433884@nixpkgs.nixlore.dev>
References: <433884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433884/commits/1fe18963edaa18aa8f3889086c72274587dbd7fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-ninja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
index 410bff0d45ae..e1efbdea7299 100644
--- a/pkgs/by-name/xd/xdg-ninja/package.nix
+++ b/pkgs/by-name/xd/xdg-ninja/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "xdg-ninja";
-  version = "0.2.0.2-unstable-2025-07-25";
+  version = "0.2.0.2-unstable-2025-08-07";
 
   src = fetchFromGitHub {
     owner = "b3nj5m1n";
     repo = "xdg-ninja";
-    rev = "611b3c43b56e994ed673b6953fa1c37c85765011";
-    hash = "sha256-yHILisO34m6XAeJ5GrxkxFUOPcAKOlpIsKYkQz9UfLc=";
+    rev = "854929e5413e8d2cf84e90c5cc3ccb0188ab5d22";
+    hash = "sha256-Kgu+LEU1SeB3ODyLihYG+IaQ2TMEFf3gxtjNM1FZz98=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
