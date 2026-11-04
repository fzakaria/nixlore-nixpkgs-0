From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.videoclip: 26.7.30.0 -> 26.11.3.0
Date: Wed, 04 Nov 2026 02:19:54 +0000
Message-ID: <582960.patch.90ffe93c567c@nixpkgs.nixlore.dev>
In-Reply-To: <582960@nixpkgs.nixlore.dev>
References: <582960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582960/commits/90ffe93c567ccdc9a1bba97c7883a611a670aeac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/videoclip.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/videoclip.nix b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
index 88f245f97540..79c558f3eef6 100644
--- a/pkgs/by-name/mp/mpv/scripts/videoclip.nix
+++ b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
@@ -10,13 +10,13 @@
 }:
 buildLua (finalAttrs: {
   pname = "videoclip";
-  version = "26.7.30.0";
+  version = "26.11.3.0";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "videoclip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4ptnF3/L3U0CDucYcd8/O5EN1mUtnor+iXLRXbiC7os=";
+    hash = "sha256-dbFe+pnEJzyeK4eoFwELAFEIyaPmcGQIX7q19DFoQ24=";
   };
 
   postPatch = ''
