From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewaita: 1.0.8 -> 1.1.0
Date: Tue, 23 Dec 2025 19:28:29 +0000
Message-ID: <473651.patch.58034551e752@nixpkgs.nixlore.dev>
In-Reply-To: <473651@nixpkgs.nixlore.dev>
References: <473651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473651/commits/58034551e7529d7c80afb024b7e96c20cb49f99a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 6fcf29703dea..620255b71b03 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -16,7 +16,7 @@
   nix-update-script,
 }:
 let
-  version = "1.0.8";
+  version = "1.1.0";
 in
 python3Packages.buildPythonApplication {
   pname = "rewaita";
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication {
     owner = "SwordPuffin";
     repo = "Rewaita";
     tag = "v${version}";
-    hash = "sha256-T1MrSg3DO6U/ztX4LYB1Uhpne+7xAfr8+INV5CyS0eE=";
+    hash = "sha256-B3CxtGKLvlGORae1b7vMDFbvNntVO24yrzbiHzOP28k=";
   };
 
   postPatch = ''
