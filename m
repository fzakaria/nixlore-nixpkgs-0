From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/gnome-circle: migrate to github based team
Date: Sat, 05 Sep 2026 16:31:03 +0000
Message-ID: <560254.patch.4ce88becdf36@nixpkgs.nixlore.dev>
In-Reply-To: <560254@nixpkgs.nixlore.dev>
References: <560254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560254/commits/4ce88becdf3655800a68148850803c5465d71346
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f41789c9e804a29a518be9539cd1f9b8769207a2)
---
 maintainers/team-list.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2361265d1feb..6b3f023d8d3a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -322,13 +322,7 @@ with lib.maintainers;
   };
 
   gnome-circle = {
-    members = [
-      aleksana
-      getchoo
-      michaelgrahamevans
-    ];
-    scope = "Maintain GNOME Circle applications.";
-    shortName = "GNOME Circle";
+    github = "gnome-circle";
   };
 
   golang = {
