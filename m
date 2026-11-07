From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/tests/radicle-ci-broker: fmt
Date: Sat, 07 Nov 2026 15:32:41 +0000
Message-ID: <584537.patch.30710209bb9f@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/30710209bb9f5af814c215dbba1041e4924c22f1
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radicle-ci-broker.nix | 32 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
index 775d10c085ed..5b431f56e20a 100644
--- a/nixos/tests/radicle-ci-broker.nix
+++ b/nixos/tests/radicle-ci-broker.nix
@@ -54,23 +54,21 @@ in
     };
   };
 
-  nodes.alice =
-    { pkgs, ... }:
-    {
-      environment.etc."gitconfig".text = ''
-        [init]
-          defaultBranch = main
-        [user]
-          email = root@alice
-          name = alice
-      '';
-
-      environment.systemPackages = with pkgs; [
-        gitMinimal
-        radicle-node
-        radicle-job
-      ];
-    };
+  nodes.alice = { pkgs, ... }: {
+    environment.etc."gitconfig".text = ''
+      [init]
+        defaultBranch = main
+      [user]
+        email = root@alice
+        name = alice
+    '';
+
+    environment.systemPackages = with pkgs; [
+      gitMinimal
+      radicle-node
+      radicle-job
+    ];
+  };
 
   interactive.sshBackdoor.enable = true;
   interactive.defaults.virtualisation.graphics = false;
