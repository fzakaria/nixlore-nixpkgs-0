From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.08.24.03 -> 26.09.06.01
Date: Sun, 06 Sep 2026 14:38:20 +0000
Message-ID: <560568.patch.09f685e531ca@nixpkgs.nixlore.dev>
In-Reply-To: <560568@nixpkgs.nixlore.dev>
References: <560568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560568/commits/09f685e531cabe63da90b6466d166a83d8ba4450
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 1f0be3b68e58..3030ff0ad8de 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.08.24.03";
-  buildId = "5805"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "2b7016e4f59fcaf8feafb16f8ff83acd3d814ac6";
+  version = "26.09.06.01";
+  buildId = "5847"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "578d4c963a132f5d8c33933655acab9a74a12429";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-aKp0QMQfnwwV2IOorHZM+qYBx0K3AAbnyrGkv2iSWHY=";
+    hash = "sha256-1nij3wldq6q6BBV/CSvgVqe7OLvvu+QSIhFQdIVVa6c=";
   };
 
   nativeBuildInputs = [
