From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: 2.10.0 -> 3.0.0
Date: Sat, 12 Sep 2026 21:09:49 +0000
Message-ID: <562694.patch.5d8ba9b1f126@nixpkgs.nixlore.dev>
In-Reply-To: <562694@nixpkgs.nixlore.dev>
References: <562694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562694/commits/5d8ba9b1f126ee763c45ce65a53d11dd5cb5bf41
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index 09bc30ca7aa4..d27be525effa 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "jellyfin-mpv-shim";
-  version = "2.10.0";
+  version = "3.0.0";
   pyproject = true;
 
   # contains shaderpacks
   src = fetchPypi {
     pname = "jellyfin_mpv_shim";
     inherit version;
-    hash = "sha256-ZWmJQJAGAonStZyWww4P+034f2vGnTwLua7KUOqoBBE=";
+    hash = "sha256-K4dmJ7/aNsxEWKLXY8RNvszmA8FstzD/Kh7M0wkU/Rs=";
   };
 
   nativeBuildInputs = [
@@ -34,10 +34,9 @@ python3Packages.buildPythonApplication rec {
     python-mpv-jsonipc
     requests
 
-    # gui + mirror dependencies
+    # gui dependencies
     pillow
     pystray
-    tkinter
 
     # discord rich presence dependency
     pypresence
