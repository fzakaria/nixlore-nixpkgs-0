From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restate: 1.7.12 -> 1.8.1
Date: Fri, 30 Oct 2026 22:43:11 +0000
Message-ID: <581169.patch.c7f1a6dbbb18@nixpkgs.nixlore.dev>
In-Reply-To: <581169@nixpkgs.nixlore.dev>
References: <581169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581169/commits/c7f1a6dbbb183f6fe7f58866605c728f6177e540
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index 69d47c8fdace..cdd6c09440b3 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -27,16 +27,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "restate";
-  version = "1.7.12";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "restatedev";
     repo = "restate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UL6FVyydzqNAsHorqQXbcXRZCZcQ0DCZho1x23YM9+o=";
+    hash = "sha256-YcBj96am1K4S7xvlMMMMy6FRXRjHqtD/F3TPLeiBqK4=";
   };
 
-  cargoHash = "sha256-bKGJZ5gmp+sG3BuMoT0i62fDJFC1mNu9iOEQFEf7rRA=";
+  cargoHash = "sha256-vE91IfxBA5PtoGAijzslpYrg5+MHR+mK4rm+e/3Grkw=";
 
   env = {
     PROTOC = lib.getExe protobuf;
