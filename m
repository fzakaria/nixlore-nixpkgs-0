From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: 3.8.20 -> 3.8.21
Date: Tue, 17 Nov 2026 04:12:52 +0000
Message-ID: <589309.patch.c4fb0a464441@nixpkgs.nixlore.dev>
In-Reply-To: <589309@nixpkgs.nixlore.dev>
References: <589309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589309/commits/c4fb0a464441de025f09b8c58ccb32cf933c4398
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index 2ef236d96363..b3503b4fb442 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gearboy";
-  version = "3.8.20";
+  version = "3.8.21";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearboy";
     tag = finalAttrs.version;
-    hash = "sha256-wpAb9c0LFigoWfdnDyVnmTVk0dqQL13ZZwdaWQjLYWY=";
+    hash = "sha256-bjWSVimeRWaP9wN3L3JMDaQuMIB5QcFO7ZxO1Hi4wKk=";
   };
 
   __structuredAttrs = true;
