From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/node: add Scrumplex
Date: Sat, 03 Oct 2026 20:10:40 +0000
Message-ID: <569950.patch.c40b6fb7f2df@nixpkgs.nixlore.dev>
In-Reply-To: <569950@nixpkgs.nixlore.dev>
References: <569950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569950/commits/c40b6fb7f2dfa9a95dd12748a0c4553308ae2c17
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 maintainers/team-list.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 68a3af855eb1..30fed02ef9f8 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -596,8 +596,11 @@ with lib.maintainers;
   };
 
   node = {
-    members = [ winter ];
-    scope = "Maintain Node.js runtimes and build tooling.";
+    members = [
+      Scrumplex
+      winter
+    ];
+    scope = "Maintain Node.js runtimes and related build tooling.";
     shortName = "Node.js";
     enableFeatureFreezePing = true;
   };
