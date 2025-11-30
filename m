From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts.videoclip: 0-unstable-2025-03-10 -> 0-unstable-2025-11-20
Date: Sun, 30 Nov 2025 15:38:07 +0000
Message-ID: <466596.patch.0bc0e2226eff@nixpkgs.nixlore.dev>
In-Reply-To: <466596@nixpkgs.nixlore.dev>
References: <466596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466596/commits/0bc0e2226effc2c300e7e95c10d9211f93f738d1
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/videoclip.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
index 6092dac5145e..cea7fc91adb2 100644
--- a/pkgs/applications/video/mpv/scripts/videoclip.nix
+++ b/pkgs/applications/video/mpv/scripts/videoclip.nix
@@ -10,13 +10,13 @@
 }:
 buildLua {
   pname = "videoclip";
-  version = "0-unstable-2025-03-10";
+  version = "0-unstable-2025-11-20";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "videoclip";
-    rev = "785eb86bc080c445e8feb947d7caa8f3a097bf2b";
-    hash = "sha256-oanc9MggMjVDrSW42XrQwwWw2YTrifiCVrg/r42oGx8=";
+    rev = "1c6531b649d3ee526cc7aa360e726aeedf43beb9";
+    hash = "sha256-lBXlvFrDC1Drz5JIiI6488UoFsXz18LAxqRpQmy1G0k=";
   };
 
   patchPhase = ''
