From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.sponsorblock-minimal: 0-unstable-2025-09-09 -> 0-unstable-2025-12-21
Date: Wed, 24 Dec 2025 18:09:30 +0000
Message-ID: <473903.patch.084b2248cacf@nixpkgs.nixlore.dev>
In-Reply-To: <473903@nixpkgs.nixlore.dev>
References: <473903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473903/commits/084b2248cacf97fb82da36810f33bd578ce6ee12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/mpv/scripts/sponsorblock-minimal.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
index 9b38977da3bb..6bbc22cd4cd6 100644
--- a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
@@ -9,15 +9,15 @@
 
 buildLua {
   pname = "mpv_sponsorblock_minimal";
-  version = "0-unstable-2025-09-09";
+  version = "0-unstable-2025-12-21";
   scriptPath = "sponsorblock_minimal.lua";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "jouni";
     repo = "mpv_sponsorblock_minimal";
-    rev = "fc0db1fbffc873ca02ced7602274393fde8857e5";
-    hash = "sha256-DOgJ1gZybfIFJQ5qt4B93ugHz1o+RJ7E8Cnb7itYfTs=";
+    rev = "8f4b186d6ea46e6fe0e5e94a53dda2f50dceb576";
+    hash = "sha256-21qucigVnEaniQh7BKwFG/PDkwV51q0kzqe0ipVH6qY=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
