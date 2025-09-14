From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: add secshell
Date: Sun, 14 Sep 2025 17:45:16 +0000
Message-ID: <442959.patch.32c8741a6998@nixpkgs.nixlore.dev>
In-Reply-To: <442959@nixpkgs.nixlore.dev>
References: <442959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442959/commits/32c8741a6998babf77238e2b65da1cb0809ce7d6
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4091318ce1ff..2a23aa2a815c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1176,6 +1176,15 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  secshell = {
+    members = [
+      felbinger
+      juli0604
+    ];
+    scope = "Maintain packages and modules created by members of Secure Shell Networks.";
+    shortName = "secshell";
+  };
+
   serokell = {
     # Verify additions by approval of an already existing member of the team.
     members = [ balsoft ];
