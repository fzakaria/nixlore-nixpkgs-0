From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.txtai: 9.10.0 -> 9.12.0
Date: Wed, 12 Aug 2026 11:04:04 +0000
Message-ID: <551822.patch.a449bcb56f9a@nixpkgs.nixlore.dev>
In-Reply-To: <551822@nixpkgs.nixlore.dev>
References: <551822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551822/commits/a449bcb56f9a6682d51e4022a30055768a945248
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index 8dff7438d4d6..54acbdb0cd0a 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -93,7 +93,7 @@
   pytestCheckHook,
 }:
 let
-  version = "9.10.0";
+  version = "9.12.0";
   agent = [
     mcpadapt
     smolagents
@@ -241,7 +241,7 @@ let
     owner = "neuml";
     repo = "txtai";
     tag = "v${version}";
-    hash = "sha256-J+JIsaK43LXPoVrrw7Eh/zVMJ1b6WAsTdghE/jLjRX0=";
+    hash = "sha256-PL6mbGQfDA8YgVJBvTbVoXNTyTlZKhSwKwslF6mG+J8=";
   };
 in
 buildPythonPackage {
