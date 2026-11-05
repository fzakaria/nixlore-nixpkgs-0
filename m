From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: 3.8.18 -> 3.8.20
Date: Thu, 05 Nov 2026 04:24:03 +0000
Message-ID: <583457.patch.17c493e5fc57@nixpkgs.nixlore.dev>
In-Reply-To: <583457@nixpkgs.nixlore.dev>
References: <583457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583457/commits/17c493e5fc574d5cccc437301af3d814ce4c0e39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index 74632e30dbcb..2ef236d96363 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gearboy";
-  version = "3.8.18";
+  version = "3.8.20";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearboy";
     tag = finalAttrs.version;
-    hash = "sha256-0aZMyYC7Ze+DQLZQ/AsTpkjaE3tLePrjly00e66M8dY=";
+    hash = "sha256-wpAb9c0LFigoWfdnDyVnmTVk0dqQL13ZZwdaWQjLYWY=";
   };
 
   __structuredAttrs = true;
