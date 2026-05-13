From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] {nixos/,tests/}bazarr: add connor-grady as maintainer
Date: Wed, 13 May 2026 06:11:00 +0000
Message-ID: <519655.patch.c20899751da2@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655/commits/c20899751da298bcce5f12084ad8dceac479243e
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 2 ++
 nixos/tests/bazarr.nix                 | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index e0c15f158133..99ed265ce8a7 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -91,4 +91,6 @@ in
       bazarr = { };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ connor-grady ];
 }
diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 0487a0d31514..79b41eb85d2e 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -6,6 +6,8 @@ in
 {
   name = "bazarr";
 
+  meta.maintainers = with lib.maintainers; [ connor-grady ];
+
   nodes.machine =
     { pkgs, ... }:
     {
