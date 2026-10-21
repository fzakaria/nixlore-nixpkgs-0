From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-l-icons: 1.8.5 -> 1.8.6
Date: Wed, 21 Oct 2026 15:35:42 +0000
Message-ID: <576891.patch.bb0e379fe7fe@nixpkgs.nixlore.dev>
In-Reply-To: <576891@nixpkgs.nixlore.dev>
References: <576891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576891/commits/bb0e379fe7fe8d1d61928fe8f9d45d5978bc06bb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-l-icons/compare/dbf96f024f7d06905d35edb40a7f127b8e54af65...9d3ea71d980fc9744c85c5e5b2dcb10bedbe0fc3
---
 pkgs/by-name/mi/mint-l-icons/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index 68e391fe3901..66c880f6e63d 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -4,32 +4,32 @@
   fetchFromGitHub,
   adwaita-icon-theme,
   hicolor-icon-theme,
+  mint-y-icons,
   gtk3,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "mint-l-icons";
-  version = "1.8.5";
+  version = "1.8.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-icons";
     # They don't really do tags, this is just a named commit.
-    rev = "dbf96f024f7d06905d35edb40a7f127b8e54af65";
-    hash = "sha256-upUgtJ9JA0CbULSPApTemeRI/+Fz2ATXvMwb8OFs7ho=";
+    rev = "9d3ea71d980fc9744c85c5e5b2dcb10bedbe0fc3";
+    hash = "sha256-6XbuDv/wp6JuL0eVpSbLWCtrVQWQlc137tO4wsP570M=";
   };
 
   propagatedBuildInputs = [
     adwaita-icon-theme
     hicolor-icon-theme
+    mint-y-icons
   ];
 
   nativeBuildInputs = [
     gtk3
   ];
 
-  # FIXME: https://hydra.nixos.org/build/287344480/nixlog/5
-  dontCheckForBrokenSymlinks = true;
   dontDropIconThemeCache = true;
 
   installPhase = ''
