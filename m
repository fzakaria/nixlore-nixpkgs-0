From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kanidm: add adamcstephens as module/test maintainer
Date: Thu, 29 Jan 2026 14:50:29 +0000
Message-ID: <485066.patch.4e4dd876a94c@nixpkgs.nixlore.dev>
In-Reply-To: <485066@nixpkgs.nixlore.dev>
References: <485066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485066/commits/4e4dd876a94c53cf145fecec44577ea99173a268
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 1 +
 nixos/tests/kanidm.nix                     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index a846ed089993..924b3f60f647 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -1070,6 +1070,7 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
+    adamcstephens
     Flakebi
     oddlama
   ];
diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index b387023e9c88..7a0fe66ae968 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -17,6 +17,7 @@ in
 {
   name = "kanidm-${kanidmPackage.version}";
   meta.maintainers = with pkgs.lib.maintainers; [
+    adamcstephens
     Flakebi
     oddlama
   ];
