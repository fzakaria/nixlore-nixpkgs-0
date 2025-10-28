From: "Sergey Gulin" <sergeygulin96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/nix-formatting: add Sereja313
Date: Tue, 28 Oct 2025 16:56:00 +0000
Message-ID: <456496.patch.c663e7f914cf@nixpkgs.nixlore.dev>
In-Reply-To: <456496@nixpkgs.nixlore.dev>
References: <456496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456496/commits/c663e7f914cf9d2259cf2aa0df25520dac23947a
X-GitHub-Login: Sereja313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself to the maintainers list and the nix-formatting team.
---
 maintainers/maintainer-list.nix | 8 ++++++++
 maintainers/team-list.nix       | 3 +--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ee193d84d31f..4100b6d95be0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23530,6 +23530,14 @@
     githubId = 5791019;
     name = "Jiuyang Liu";
   };
+  Sereja313 = {
+    name = "Sergey Gulin";
+    github = "Sereja313";
+    githubId = 112060595;
+    email = "sergeygulin96@gmail.com";
+    matrix = "@sereja:sereja.xyz";
+    keys = [ { fingerprint = "AEF0 79C6 7618 8929 4124  22DB 3AB4 2DF3 F50E 3420"; } ];
+  };
   serge = {
     email = "sb@canva.com";
     github = "serge-belov";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1ad64b5bc2df..de7d9e27a22b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -358,8 +358,7 @@ with lib.maintainers;
       _0x4A6F
       MattSturgeon
       jfly
-      # Not in the maintainer list
-      # Sereja313
+      Sereja313
     ];
     scope = "Nix formatting team: https://nixos.org/community/teams/formatting/";
     shortName = "Nix formatting team";
