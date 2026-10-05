From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet-pilot: 1.35.0 -> 2.2.2
Date: Mon, 05 Oct 2026 02:37:52 +0000
Message-ID: <570359.patch.5d778928642a@nixpkgs.nixlore.dev>
In-Reply-To: <570359@nixpkgs.nixlore.dev>
References: <570359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570359/commits/5d778928642a971fefaecf1b68fea992f90aef3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jet-pilot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
index 96dce6edbfab..05067ce5fbf7 100644
--- a/pkgs/by-name/je/jet-pilot/package.nix
+++ b/pkgs/by-name/je/jet-pilot/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "jet-pilot";
-  version = "1.35.0";
+  version = "2.2.2";
 
   src = fetchurl {
     url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/JET.Pilot_${version}_amd64.AppImage";
-    hash = "sha256-W1VRV29ZV8nD3wAcSNAsWguN8s+zio0lsVaZwAnCOwE=";
+    hash = "sha256-GhXG9DtYW0qW3F2kRETTHTwha9vfFvODamMkGRhwx+4=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
