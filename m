From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.thumbfast: 0-unstable-2026-06-28 -> 0-unstable-2026-11-25
Date: Sat, 05 Dec 2026 03:37:55 +0000
Message-ID: <597783.patch.7b082d4a4442@nixpkgs.nixlore.dev>
In-Reply-To: <597783@nixpkgs.nixlore.dev>
References: <597783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597783/commits/7b082d4a4442393acf4908740a4ffb166033dff9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/thumbfast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/thumbfast.nix b/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
index 3166faf04e7c..1179f5d181ae 100644
--- a/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
+++ b/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
@@ -8,13 +8,13 @@
 
 buildLua {
   pname = "mpv-thumbfast";
-  version = "0-unstable-2026-06-28";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "po5";
     repo = "thumbfast";
-    rev = "0f711de3138c9bd6718209d819ac54022c23ded2";
-    hash = "sha256-LVeEtzOMVSgBqN9z6VQLZnxXfrOUoQPOWazVXmj3ZFY=";
+    rev = "3b02f84d6f1fd2fd94110357e06b989883420a8c";
+    hash = "sha256-XhN9m4flrGQnnWAjPagiWFPc09KkR8ZIk/kehzXLjuU=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
