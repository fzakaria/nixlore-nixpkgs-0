From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.visualizer: 0-unstable-2025-04-12 -> 0-unstable-2025-11-07
Date: Mon, 10 Nov 2025 18:06:38 +0000
Message-ID: <460412.patch.6a9d42246e07@nixpkgs.nixlore.dev>
In-Reply-To: <460412@nixpkgs.nixlore.dev>
References: <460412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460412/commits/6a9d42246e07a2eb1a53b9719d5c1c9affb877d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/visualizer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/visualizer.nix b/pkgs/applications/video/mpv/scripts/visualizer.nix
index 1f339bdbeffc..aa31c79ee833 100644
--- a/pkgs/applications/video/mpv/scripts/visualizer.nix
+++ b/pkgs/applications/video/mpv/scripts/visualizer.nix
@@ -6,13 +6,13 @@
 }:
 buildLua {
   pname = "visualizer";
-  version = "0-unstable-2025-04-12";
+  version = "0-unstable-2025-11-07";
 
   src = fetchFromGitHub {
     owner = "mfcc64";
     repo = "mpv-scripts";
-    rev = "bf6776f5c3dae8d83ba29b820496af89dc436613";
-    sha256 = "9ApUBXjH4TKPP4P/fUXSNYbJu2AH6HBYt+1K+sHB7yE=";
+    rev = "fd73f95c6b642366adf1df8dd4ff998d89d2e13e";
+    sha256 = "+4QV1f+8YffevXNYETHDl4Rwb5cDx+YBbaDk7MscHEU=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
