From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.08.17.03 -> 25.09.09.02
Date: Tue, 09 Sep 2025 11:40:57 +0000
Message-ID: <441441.patch.fb2cf6c80943@nixpkgs.nixlore.dev>
In-Reply-To: <441441@nixpkgs.nixlore.dev>
References: <441441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441441/commits/fb2cf6c809439b4befa98d9cd62d3ddae300d1b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 80ee16757d6b..97edb0e25e5e 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.08.17.03";
-  buildId = "5045"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "977e47bd2addb50ced3a81ee8a006bfc050e8afa";
+  version = "25.09.09.02";
+  buildId = "5131"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "fa3f1a9aaca5e57bfa6d2e18a0a8688c7608b747";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-VnHuFL+EDHfYdjYNhLQDiNQGK/X97HD3hJ8xAftFzFk=";
+    hash = "sha256-MJzrQDMsnbjua76twT+swZ1fMiRqokqlxg0ce1fnvLU=";
   };
 
   nativeBuildInputs = [
