From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] teams/danklinux: init
Date: Sun, 14 Dec 2025 01:12:09 +0000
Message-ID: <470576.patch.ab1889dd8d40@nixpkgs.nixlore.dev>
In-Reply-To: <470576@nixpkgs.nixlore.dev>
References: <470576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470576/commits/ab1889dd8d405c5b7a5fad9a45a0082644a79143
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6d09fe0932b7..be89875bead4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -251,6 +251,15 @@ with lib.maintainers;
     shortName = "Cyberus Technology employees";
   };
 
+  danklinux = {
+    members = [
+      luckshiba
+      marcusramberg
+    ];
+    scope = "Maintain DankMaterialShell and related packages and modules from Dank Linux.";
+    shortName = "Dank Linux";
+  };
+
   darwin = {
     github = "darwin-core";
     enableFeatureFreezePing = true;
