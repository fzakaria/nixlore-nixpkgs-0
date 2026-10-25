From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.qt6: 1.2.2 -> 1.2.3
Date: Sun, 25 Oct 2026 16:32:43 +0000
Message-ID: <578881.patch.8764c9b2584b@nixpkgs.nixlore.dev>
In-Reply-To: <578881@nixpkgs.nixlore.dev>
References: <578881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578881/commits/8764c9b2584bef9a3245ef98557e75ad301c2c59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/qt6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
index d3567cc42e96..48365dd581b0 100644
--- a/pkgs/development/emilua-plugins/qt6/default.nix
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emilua-qt6";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "qt6";
     rev = "v${version}";
-    hash = "sha256-Ch99ntLreiOjACxyJVR4174sHJT8EYXzDGPdysqmBXM=";
+    hash = "sha256-WMTvwjNYcYpx59QWGv5xWY119feoBgb2x0md+Uq+gzQ=";
   };
 
   patches = [
