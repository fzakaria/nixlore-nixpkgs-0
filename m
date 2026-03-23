From: "milas0" <anton_bergmark@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixed some failed PR tests
Date: Mon, 23 Mar 2026 10:42:21 +0000
Message-ID: <502511.patch.9ae52a5a4c3c@nixpkgs.nixlore.dev>
In-Reply-To: <502511@nixpkgs.nixlore.dev>
References: <502511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502511/commits/9ae52a5a4c3cf66e1870b0fdd5cb6a7f3fd5ec73
X-GitHub-Login: milas0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++++++
 nixos/modules/programs/antigravity.nix | 11 ++++++++---
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4b13f7911470..778ce7131af7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17665,6 +17665,12 @@
     name = "Marcin Mikuła";
     keys = [ { fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37"; } ];
   };
+  milas = {
+    email = "antonbergmark@gmail.com";
+    github = "milas0";
+    githubId = 56896821;
+    name = "Anton Bergmark";
+  };
   milesbreslin = {
     email = "milesbreslin@gmail.com";
     github = "MilesBreslin";
diff --git a/nixos/modules/programs/antigravity.nix b/nixos/modules/programs/antigravity.nix
index 50e96045d813..08cd0343816d 100644
--- a/nixos/modules/programs/antigravity.nix
+++ b/nixos/modules/programs/antigravity.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.programs.antigravity;
@@ -53,5 +58,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ milas0 ];
-}
\ No newline at end of file
+  meta.maintainers = with lib.maintainers; [ milas ];
+}
