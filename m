From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.videoclip: 0-unstable-2026-01-19 -> 0-unstable-2026-01-22
Date: Fri, 13 Feb 2026 03:41:19 +0000
Message-ID: <489997.patch.08ed3b380d10@nixpkgs.nixlore.dev>
In-Reply-To: <489997@nixpkgs.nixlore.dev>
References: <489997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489997/commits/08ed3b380d10306407a0eea556d60aa0e0813f93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/videoclip.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/videoclip.nix b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
index 8c7c0b2b8b51..60babeb5fe0c 100644
--- a/pkgs/by-name/mp/mpv/scripts/videoclip.nix
+++ b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
@@ -10,13 +10,13 @@
 }:
 buildLua {
   pname = "videoclip";
-  version = "0-unstable-2026-01-19";
+  version = "0-unstable-2026-01-22";
 
   src = fetchFromGitHub {
     owner = "Ajatt-Tools";
     repo = "videoclip";
-    rev = "d2278972a5aac714b27c65f8acd92f0aee84cc77";
-    hash = "sha256-OZLPKwBoFPo/1lHnUeGIwdLjkE3eogYLMLaFd2NqSV4=";
+    rev = "4856934684e4490fc0cab0b58054eac5f07754d7";
+    hash = "sha256-JQGPiVRMPZa4AkxqrNlTzC2QnJ4/kQov01nIcUuFy6I=";
   };
 
   patchPhase = ''
