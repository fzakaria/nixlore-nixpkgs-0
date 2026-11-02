From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: sync node from github
Date: Mon, 02 Nov 2026 02:34:09 +0000
Message-ID: <582055.patch.eccbcc07e36e@nixpkgs.nixlore.dev>
In-Reply-To: <582055@nixpkgs.nixlore.dev>
References: <582055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582055/commits/eccbcc07e36ed1041dd78aac7d6105fe38b719b6
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0fd0042f38b7..4baa2c4a5c53 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -601,9 +601,7 @@ with lib.maintainers;
   };
 
   node = {
-    members = [ winter ];
-    scope = "Maintain Node.js runtimes and build tooling.";
-    shortName = "Node.js";
+    github = "node";
     enableFeatureFreezePing = true;
   };
 
