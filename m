From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/jolt: add yogthos as maintainer
Date: Tue, 17 Nov 2026 02:22:55 +0000
Message-ID: <589285.patch.60bc8621299d@nixpkgs.nixlore.dev>
In-Reply-To: <589285@nixpkgs.nixlore.dev>
References: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285/commits/60bc8621299d54d3f528f795a007fece42be5a91
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/jolt.nix | 5 ++++-
 nixos/tests/jolt.nix            | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/jolt.nix b/nixos/modules/programs/jolt.nix
index 1a45af3fed94..ae233fbb74bd 100644
--- a/nixos/modules/programs/jolt.nix
+++ b/nixos/modules/programs/jolt.nix
@@ -40,5 +40,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ crimeminister ];
+  meta.maintainers = with lib.maintainers; [
+    crimeminister
+    yogthos
+  ];
 }
diff --git a/nixos/tests/jolt.nix b/nixos/tests/jolt.nix
index 238990f3c4b9..4d545565500c 100644
--- a/nixos/tests/jolt.nix
+++ b/nixos/tests/jolt.nix
@@ -2,7 +2,10 @@
 
 {
   name = "jolt";
-  meta.maintainers = with lib.maintainers; [ crimeminister ];
+  meta.maintainers = with lib.maintainers; [
+    crimeminister
+    yogthos
+  ];
 
   nodes.machine =
     { pkgs, ... }:
