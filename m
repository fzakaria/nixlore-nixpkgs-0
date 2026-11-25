From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuigreet: 0.11.1 -> 0.11.2
Date: Wed, 25 Nov 2026 18:32:06 +0000
Message-ID: <593217.patch.b49c68a6d93b@nixpkgs.nixlore.dev>
In-Reply-To: <593217@nixpkgs.nixlore.dev>
References: <593217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593217/commits/b49c68a6d93ba85a32771fa7048e5b23dc9db4cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I85084ebbd9b5ba94e98d1d73492a3b146a6a6964
(cherry picked from commit daca485e5b2f537deecdb15365fc1343109a3c67)
---
 pkgs/by-name/tu/tuigreet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
index 86f2afa8f4ab..689fa5b51ffe 100644
--- a/pkgs/by-name/tu/tuigreet/package.nix
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuigreet";
-  version = "0.11.1";
+  version = "0.11.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tuigreet";
     repo = "tuigreet";
     tag = finalAttrs.version;
-    hash = "sha256-nZkZY4ZlywDUbOWmDpj1ubjoiLQamYCwTV72N0Lgb8g=";
+    hash = "sha256-zBuauiyIc/Z9QKFkx8m/3sro0vRy/Glrqx2gD7wtfhY=";
   };
 
-  cargoHash = "sha256-5Q4E8nnmQ109gcfxxctn/rne5N4Qvz2Pft6o7as2fSc=";
+  cargoHash = "sha256-pH2Chqa7Pl9Oj+9YcwXtK21EUvSF7rp7lmT12Vg8ud4=";
 
   nativeBuildInputs = [
     installShellFiles
