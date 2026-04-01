From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.syncthing-{folders,no-settings}: clarify names
Date: Wed, 01 Apr 2026 11:50:39 +0000
Message-ID: <505674.patch.6455637cda21@nixpkgs.nixlore.dev>
In-Reply-To: <505674@nixpkgs.nixlore.dev>
References: <505674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505674/commits/6455637cda21eb0dc3cd3516ad1593752d71674c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change test names to match the name of the test, so different syncthing
tests can be distinguished.
---
 nixos/tests/syncthing/folders.nix     | 2 +-
 nixos/tests/syncthing/no-settings.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/syncthing/folders.nix b/nixos/tests/syncthing/folders.nix
index 267926135ee3..d0d889e7d6d5 100644
--- a/nixos/tests/syncthing/folders.nix
+++ b/nixos/tests/syncthing/folders.nix
@@ -6,7 +6,7 @@ let
   testPassword = "it's a secret";
 in
 {
-  name = "syncthing";
+  name = "syncthing-folders";
   meta.maintainers = with pkgs.lib.maintainers; [ zarelit ];
 
   nodes = {
diff --git a/nixos/tests/syncthing/no-settings.nix b/nixos/tests/syncthing/no-settings.nix
index ee79d389e92a..c389d95ac7fa 100644
--- a/nixos/tests/syncthing/no-settings.nix
+++ b/nixos/tests/syncthing/no-settings.nix
@@ -1,6 +1,6 @@
 { lib, pkgs, ... }:
 {
-  name = "syncthing";
+  name = "syncthing-no-settings";
   meta.maintainers = with pkgs.lib.maintainers; [ chkno ];
 
   nodes = {
