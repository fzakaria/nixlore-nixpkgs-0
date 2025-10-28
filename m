From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.teams.formatter: Link with GitHub team
Date: Tue, 28 Oct 2025 20:09:55 +0000
Message-ID: <456560.patch.1cc76d17e7e5@nixpkgs.nixlore.dev>
In-Reply-To: <456560@nixpkgs.nixlore.dev>
References: <456560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456560/commits/1cc76d17e7e59c21ba3a5461b056e48916b11a6f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index de7d9e27a22b..d6843424df61 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -351,17 +351,7 @@ with lib.maintainers;
   };
 
   formatter = {
-    members = [
-      piegames
-      infinisil
-      das_j
-      _0x4A6F
-      MattSturgeon
-      jfly
-      Sereja313
-    ];
-    scope = "Nix formatting team: https://nixos.org/community/teams/formatting/";
-    shortName = "Nix formatting team";
+    github = "nix-formatting";
   };
 
   freedesktop = {
