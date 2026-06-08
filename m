From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/gnome-circle: migrate to github based team
Date: Mon, 08 Jun 2026 16:13:16 +0000
Message-ID: <529587.patch.f41789c9e804@nixpkgs.nixlore.dev>
In-Reply-To: <529587@nixpkgs.nixlore.dev>
References: <529587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529587/commits/f41789c9e804a29a518be9539cd1f9b8769207a2
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index dfd531e78a99..8072a3907eeb 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -321,13 +321,7 @@ with lib.maintainers;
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
