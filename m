From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharedown: 5.3.6-unstable-2025-12-16 -> 20261108143224-unstable-2026-11-08
Date: Sun, 04 Jan 2026 13:51:52 +0000
Message-ID: <476857.patch.32bcf2ed02eb@nixpkgs.nixlore.dev>
In-Reply-To: <476857@nixpkgs.nixlore.dev>
References: <476857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476857/commits/32bcf2ed02ebf28be487376c0f07b81b131c417c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharedown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/sharedown/package.nix b/pkgs/by-name/sh/sharedown/package.nix
index 610bea901895..d299518d0248 100644
--- a/pkgs/by-name/sh/sharedown/package.nix
+++ b/pkgs/by-name/sh/sharedown/package.nix
@@ -23,16 +23,16 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "Sharedown";
-  version = "5.3.6-unstable-2025-12-16";
+  version = "20261108143224-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "kylon";
     repo = "Sharedown";
-    rev = "5d0cbe2d25de6e288e35bd549f436b090d6e287a";
-    hash = "sha256-yHnTS3B3lWSkAVlUNQYFuKIHM96d1ZeVWImJqXjlfMw=";
+    rev = "2ad57d147e4e944912a4d312cc4d5bc2022242e2";
+    hash = "sha256-QnAeHNmMFOpMbVeRFrbJbjU8npAVVYdRCU3LT750nuU=";
   };
 
-  npmDepsHash = "sha256-YmrSIOi9WpqDPC9Tj1oTprdCFDdYj6C91kg567+/3ik=";
+  npmDepsHash = "sha256-YaBc2isos3/pDpXZ8bCeOzT1bOEJYhu8yi0T5+HaG7o=";
 
   nativeBuildInputs = [
     copyDesktopItems
