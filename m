From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.03.21.03 -> 26.04.16.02
Date: Thu, 16 Apr 2026 20:20:48 +0000
Message-ID: <510706.patch.2e2688ff12fc@nixpkgs.nixlore.dev>
In-Reply-To: <510706@nixpkgs.nixlore.dev>
References: <510706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510706/commits/2e2688ff12fc40612fff319a570f6fe8edc91e9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 977599560c2b..737914263b88 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.03.21.03";
-  buildId = "5526"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "cd3c4695cf4be1f1aa59211fcc183f603e6c6343";
+  version = "26.04.16.02";
+  buildId = "5566"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "047950f997ecf24c3ec5cc01244ffbe2fdc601d9";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-pKKVdCkeqTIFH0iqpko5LuDj9qqLubD+cltkwo86bXg=";
+    hash = "sha256-lj2cBwtalTK5wJrIzKcZKirviodUehqIagL9j61iTyM=";
   };
 
   nativeBuildInputs = [
