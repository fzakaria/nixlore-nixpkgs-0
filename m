From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams.forgejo: move to github managed team
Date: Wed, 29 Apr 2026 14:28:52 +0000
Message-ID: <514746.patch.2bc8951979b4@nixpkgs.nixlore.dev>
In-Reply-To: <514746@nixpkgs.nixlore.dev>
References: <514746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514746/commits/2bc8951979b4b5cd3d24f916304fa79c5bc14fff
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9d228a66b7f2..b6308dea77f6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -271,17 +271,7 @@ with lib.maintainers;
   };
 
   forgejo = {
-    members = [
-      adamcstephens
-      bendlas
-      christoph-heiss
-      emilylange
-      marie
-      pyrox0
-      tebriel
-    ];
-    scope = "Maintain the Forgejo code forge, packages and modules.";
-    shortName = "Forgejo";
+    github = "forgejo";
   };
 
   formatter = {
