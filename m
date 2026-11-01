From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: 6.19.1 -> 6.19.4
Date: Sun, 01 Nov 2026 15:17:36 +0000
Message-ID: <581799.patch.3bbb048768de@nixpkgs.nixlore.dev>
In-Reply-To: <581799@nixpkgs.nixlore.dev>
References: <581799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581799/commits/3bbb048768dedb5fe4eee1bdd8ad93a3b9afe73d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 04debc669e0e..600775f83f15 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -6,7 +6,7 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
-  version = "6.19.1";
+  version = "6.19.4";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -15,10 +15,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "civicrm-core";
     tag = finalAttrs.version;
-    hash = "sha256-kk2q9aHP2XGcZGkNbsWsVEvAoS24AEKPzS9K9jY5taM=";
+    hash = "sha256-uLVW2b+J0unvY1GcORMmwGl/77V8JwlJbmJRIaq4lbM=";
   };
 
-  vendorHash = "sha256-t4JgbHhZIEGVyzvCofWPTpSEvP+kKuTwfGAnZJtEkFA=";
+  vendorHash = "sha256-oDk/iLjBJA8dj+65zMU6KkoWQwCa20X2v2cY4veN+Ag=";
 
   installPhase = ''
     runHook preInstall
