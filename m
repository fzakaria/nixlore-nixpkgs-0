From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop builditluc
Date: Sat, 08 Nov 2025 16:29:56 +0000
Message-ID: <459798.patch.f699d01398a5@nixpkgs.nixlore.dev>
In-Reply-To: <459798@nixpkgs.nixlore.dev>
References: <459798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459798/commits/f699d01398a56151de271db600cbc0f12affe8d9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive for the last 6+ months, despite multiple requested reviews.
---
 maintainers/maintainer-list.nix              | 7 -------
 pkgs/by-name/co/codecrafters-cli/package.nix | 2 +-
 pkgs/by-name/ho/hoard/package.nix            | 4 +---
 pkgs/by-name/wi/wiki-tui/package.nix         | 1 -
 pkgs/by-name/yo/youki/package.nix            | 2 +-
 5 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 535ef1d43934..2346a79427ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3914,13 +3914,6 @@
     githubId = 7214361;
     name = "Roman Gerasimenko";
   };
-  builditluc = {
-    email = "git@builditluc.eu";
-    github = "Builditluc";
-    githubId = 37375448;
-    name = "Builditluc";
-    keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
-  };
   burmudar = {
     email = "william.bezuidenhout@gmail.com";
     github = "burmudar";
diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
index 8c62003995aa..90ad8f18b2c0 100644
--- a/pkgs/by-name/co/codecrafters-cli/package.nix
+++ b/pkgs/by-name/co/codecrafters-cli/package.nix
@@ -48,7 +48,7 @@ buildGoModule rec {
     description = "CodeCrafters CLI to run tests";
     mainProgram = "codecrafters";
     homepage = "https://github.com/codecrafters-io/cli";
-    maintainers = with maintainers; [ builditluc ];
+    maintainers = [ ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/by-name/ho/hoard/package.nix b/pkgs/by-name/ho/hoard/package.nix
index 693378367f2b..aea4fa020543 100644
--- a/pkgs/by-name/ho/hoard/package.nix
+++ b/pkgs/by-name/ho/hoard/package.nix
@@ -30,9 +30,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/hyde46/hoard";
     changelog = "https://github.com/Hyde46/hoard/blob/${src.rev}/CHANGES.md";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      builditluc
-    ];
+    maintainers = [ ];
     mainProgram = "hoard";
   };
 }
diff --git a/pkgs/by-name/wi/wiki-tui/package.nix b/pkgs/by-name/wi/wiki-tui/package.nix
index 29f3949cab31..245e9645a101 100644
--- a/pkgs/by-name/wi/wiki-tui/package.nix
+++ b/pkgs/by-name/wi/wiki-tui/package.nix
@@ -34,7 +34,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       lom
-      builditluc
       matthiasbeyer
     ];
     mainProgram = "wiki-tui";
diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
index 29ce3647255d..c653d68ebb83 100644
--- a/pkgs/by-name/yo/youki/package.nix
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://containers.github.io/youki/";
     changelog = "https://github.com/containers/youki/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ builditluc ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "youki";
   };
