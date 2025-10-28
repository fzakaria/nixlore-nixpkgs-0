From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] teams/loongarch64: init
Date: Tue, 28 Oct 2025 10:35:01 +0000
Message-ID: <456422.patch.8f1c6f978d21@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/8f1c6f978d21d2c0567080d8298cf6ddd5ad9e05
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked from commit 2ddd879d9e107094316303f217520e6b95111c71)
---
 maintainers/team-list.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8ff4084d06de..652806731c6e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -769,6 +769,20 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  loongarch64 = {
+    members = [
+      aleksana
+      Cryolitia
+      darkyzhou
+      dramforever
+      wegank
+    ];
+    githubTeams = [ "loongarch64" ];
+    scope = "Maintain LoongArch64 related packages and code";
+    shortName = "LoongArch64";
+    enableFeatureFreezePing = true;
+  };
+
   lua = {
     githubTeams = [ "lua" ];
     scope = "Maintain the lua ecosystem.";
