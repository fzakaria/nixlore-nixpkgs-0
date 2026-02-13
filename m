From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.videoclip: fix missing version prefix
Date: Fri, 13 Feb 2026 20:07:42 +0000
Message-ID: <490206.patch.3958904d95e4@nixpkgs.nixlore.dev>
In-Reply-To: <490206@nixpkgs.nixlore.dev>
References: <490206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490206/commits/3958904d95e4a1a6782d99f0ab2a3d32ec98caf2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/videoclip.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/videoclip.nix b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
index 60babeb5fe0c..2669a7831aef 100644
--- a/pkgs/by-name/mp/mpv/scripts/videoclip.nix
+++ b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
@@ -10,7 +10,7 @@
 }:
 buildLua {
   pname = "videoclip";
-  version = "0-unstable-2026-01-22";
+  version = "0.2-unstable-2026-01-22";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
@@ -31,7 +31,7 @@ buildLua {
   scriptPath = ".";
   passthru.scriptName = "videoclip";
   passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
+    tagPrefix = "v";
   };
 
   meta = {
