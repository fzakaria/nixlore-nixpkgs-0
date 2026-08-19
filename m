From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderkittens: 0-unstable-2026-07-13 -> 0-unstable-2026-08-18
Date: Wed, 19 Aug 2026 18:03:17 +0000
Message-ID: <554390.patch.32834f7b6761@nixpkgs.nixlore.dev>
In-Reply-To: <554390@nixpkgs.nixlore.dev>
References: <554390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554390/commits/32834f7b67616380ad2ad136f8f0a2344157c52f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thunderkittens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thunderkittens/package.nix b/pkgs/by-name/th/thunderkittens/package.nix
index fc43e415d613..a27a39d0e8f0 100644
--- a/pkgs/by-name/th/thunderkittens/package.nix
+++ b/pkgs/by-name/th/thunderkittens/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "thunderkittens";
-  version = "0-unstable-2026-07-13";
+  version = "0-unstable-2026-08-18";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -15,8 +15,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "HazyResearch";
     repo = "ThunderKittens";
-    rev = "1c3920d993404dd49a6d4c7267ea11d583bd5c68";
-    hash = "sha256-I/pzSZDx5eEimz8s+GQrQroqyQOEtNB+kas99LBM590=";
+    rev = "0230013a72b51338a137b50f69538ec69d4d4675";
+    hash = "sha256-lo+3k8WLpEXhRM+0k4OD8lMngoHUi+WKdWnAjqw1Dzk=";
   };
 
   dontBuild = true;
