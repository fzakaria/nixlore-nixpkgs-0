From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.teams: form ctrl-os team
Date: Wed, 12 Nov 2025 13:16:33 +0000
Message-ID: <460921.patch.22099746d219@nixpkgs.nixlore.dev>
In-Reply-To: <460921@nixpkgs.nixlore.dev>
References: <460921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460921/commits/22099746d219159306dd05e49219f1a921eceaf5
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While both @cyberus and @ctrl-os are Cyberus Technology employees, we
have a different enough focus to warrant splitting us up into separate
teams.
---
 maintainers/team-list.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 857e84b7d286..1bd5ed4e9949 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -226,6 +226,18 @@ with lib.maintainers;
     shortName = "Cosmopolitan";
   };
 
+  ctrl-os = {
+    # Existing members may approve additions.
+    members = [
+      blitz
+      messemar
+      flyfloh
+    ];
+
+    scope = "Team of Cyberus Technology employees that maintain packages relevant to CTRL-OS";
+    shortName = "CTRL-OS";
+  };
+
   cuda = {
     github = "cuda-maintainers";
   };
@@ -234,7 +246,6 @@ with lib.maintainers;
     # Verify additions by approval of an already existing member of the team.
     members = [
       xanderio
-      blitz
       snu
       e1mo
     ];
