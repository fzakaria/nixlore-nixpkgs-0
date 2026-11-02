From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: sync node from github
Date: Mon, 02 Nov 2026 03:07:27 +0000
Message-ID: <582068.patch.e3611da3337d@nixpkgs.nixlore.dev>
In-Reply-To: <582068@nixpkgs.nixlore.dev>
References: <582068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582068/commits/e3611da3337d2cb383cfa6a46782b42565ff9830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eccbcc07e36ed1041dd78aac7d6105fe38b719b6)
---
 maintainers/team-list.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 781afa57f317..b2c1bc6ab438 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -596,9 +596,7 @@ with lib.maintainers;
   };
 
   node = {
-    members = [ winter ];
-    scope = "Maintain Node.js runtimes and build tooling.";
-    shortName = "Node.js";
+    github = "node";
     enableFeatureFreezePing = true;
   };
 
