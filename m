From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixosTests.syncthing*: add me-and as maintainer
Date: Tue, 29 Sep 2026 12:45:10 +0000
Message-ID: <568245.patch.67e72085650d@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/67e72085650dc3847813a1aa560e1151676aa787
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/syncthing/defaults.nix        | 5 ++++-
 nixos/tests/syncthing/folders.nix         | 5 ++++-
 nixos/tests/syncthing/guiPassword.nix     | 5 ++++-
 nixos/tests/syncthing/guiPasswordFile.nix | 5 ++++-
 nixos/tests/syncthing/init.nix            | 5 ++++-
 nixos/tests/syncthing/main.nix            | 5 ++++-
 nixos/tests/syncthing/many-devices.nix    | 5 ++++-
 nixos/tests/syncthing/no-settings.nix     | 5 ++++-
 nixos/tests/syncthing/relay.nix           | 2 +-
 9 files changed, 33 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/syncthing/defaults.nix b/nixos/tests/syncthing/defaults.nix
index d592be270103..e0d449f4b42c 100644
--- a/nixos/tests/syncthing/defaults.nix
+++ b/nixos/tests/syncthing/defaults.nix
@@ -4,7 +4,10 @@ let
 in
 {
   name = "syncthing-defaults";
-  meta.maintainers = with lib.maintainers; [ seudonym ];
+  meta.maintainers = with lib.maintainers; [
+    seudonym
+    me-and
+  ];
 
   containers.machine =
     { pkgs, ... }:
diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
index 9126471d05b8..9899cd6ead6e 100644
--- a/nixos/tests/syncthing/folders.nix
+++ b/nixos/tests/syncthing/folders.nix
@@ -154,7 +154,10 @@ let
 in
 {
   name = "syncthing-folders";
-  meta.maintainers = with lib.maintainers; [ zarelit ];
+  meta.maintainers = with lib.maintainers; [
+    zarelit
+    me-and
+  ];
 
   # Run from the root of the nixpkgs repository with
   #
diff --git a/nixos/tests/syncthing/guiPassword.nix b/nixos/tests/syncthing/guiPassword.nix
index 7356499f661d..3c573eac8e31 100644
--- a/nixos/tests/syncthing/guiPassword.nix
+++ b/nixos/tests/syncthing/guiPassword.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "syncthing-guiPassword";
-  meta.maintainers = with lib.maintainers; [ nullcube ];
+  meta.maintainers = with lib.maintainers; [
+    nullcube
+    me-and
+  ];
   enableOCR = true;
 
   nodes.machine = { pkgs, ... }: {
diff --git a/nixos/tests/syncthing/guiPasswordFile.nix b/nixos/tests/syncthing/guiPasswordFile.nix
index 4bb2f387dad7..713a8928b0d7 100644
--- a/nixos/tests/syncthing/guiPasswordFile.nix
+++ b/nixos/tests/syncthing/guiPasswordFile.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "syncthing-guiPasswordFile";
-  meta.maintainers = with lib.maintainers; [ nullcube ];
+  meta.maintainers = with lib.maintainers; [
+    nullcube
+    me-and
+  ];
   enableOCR = true;
 
   nodes.machine = { pkgs, ... }: {
diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
index 31dd176f2563..81fb1fe8e5c7 100644
--- a/nixos/tests/syncthing/init.nix
+++ b/nixos/tests/syncthing/init.nix
@@ -6,7 +6,10 @@ let
 in
 {
   name = "syncthing-init";
-  meta.maintainers = with lib.maintainers; [ lassulus ];
+  meta.maintainers = with lib.maintainers; [
+    lassulus
+    me-and
+  ];
 
   containers.machine = {
     services.syncthing = {
diff --git a/nixos/tests/syncthing/main.nix b/nixos/tests/syncthing/main.nix
index 1ec8e931f848..de45b64cd8e6 100644
--- a/nixos/tests/syncthing/main.nix
+++ b/nixos/tests/syncthing/main.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "syncthing";
-  meta.maintainers = with lib.maintainers; [ chkno ];
+  meta.maintainers = with lib.maintainers; [
+    chkno
+    me-and
+  ];
 
   containers = rec {
     a = { pkgs, ... }: {
diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 925333bf4e71..d691563b2886 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -134,7 +134,10 @@ let
 in
 {
   name = "syncthing-many-devices";
-  meta.maintainers = with lib.maintainers; [ doronbehar ];
+  meta.maintainers = with lib.maintainers; [
+    doronbehar
+    me-and
+  ];
 
   containers.machine = { lib, pkgs, ... }: {
     environment.systemPackages =
diff --git a/nixos/tests/syncthing/no-settings.nix b/nixos/tests/syncthing/no-settings.nix
index 9e5618952b76..c29d18092c3d 100644
--- a/nixos/tests/syncthing/no-settings.nix
+++ b/nixos/tests/syncthing/no-settings.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "syncthing-no-settings";
-  meta.maintainers = with lib.maintainers; [ chkno ];
+  meta.maintainers = with lib.maintainers; [
+    chkno
+    me-and
+  ];
 
   containers = {
     a = {
diff --git a/nixos/tests/syncthing/relay.nix b/nixos/tests/syncthing/relay.nix
index d5408b7154a7..48fdf3d6e4d1 100644
--- a/nixos/tests/syncthing/relay.nix
+++ b/nixos/tests/syncthing/relay.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "syncthing-relay";
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.me-and ];
 
   containers.machine = { pkgs, ... }: {
     environment.systemPackages = [ pkgs.jq ];
