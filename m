From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-playlistmanager: 0-unstable-2025-12-17 -> 0-unstable-2026-03-16
Date: Mon, 23 Mar 2026 20:23:28 +0000
Message-ID: <502800.patch.863c2ae018a2@nixpkgs.nixlore.dev>
In-Reply-To: <502800@nixpkgs.nixlore.dev>
References: <502800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502800/commits/863c2ae018a2a80c47d93708c66d21a38fc4e68d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix b/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix
index 6c333dc56c08..e0ee7967d903 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix
@@ -8,13 +8,13 @@
 
 buildLua {
   pname = "mpv-playlistmanager";
-  version = "0-unstable-2025-12-17";
+  version = "0-unstable-2026-03-16";
 
   src = fetchFromGitHub {
     owner = "jonniek";
     repo = "mpv-playlistmanager";
-    rev = "75caa611c9dab164e74a04a62abfbf508e51d71e";
-    hash = "sha256-wSyxcR+qIWozbDjrZT+B6SgFaigSWofExdsZ2fF7/uY=";
+    rev = "2eb09e1e7a2f66549145b728d570fda83703ed86";
+    hash = "sha256-NZ6tRq0DLzg1NlpIwbMZPoWQmJZ0cynDuyF5TGazOfc=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
