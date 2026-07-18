From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop benesim
Date: Sat, 18 Jul 2026 04:17:24 +0000
Message-ID: <543117.patch.ee2dd5f3899a@nixpkgs.nixlore.dev>
In-Reply-To: <543117@nixpkgs.nixlore.dev>
References: <543117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543117/commits/ee2dd5f3899a0877133532e731764f1a5294d0f5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 7 -------
 pkgs/by-name/ph/photoprism/backend.nix  | 1 -
 pkgs/by-name/ph/photoprism/frontend.nix | 1 -
 pkgs/by-name/ph/photoprism/package.nix  | 1 -
 4 files changed, 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 63ef1e025c0d..4a617e2e9412 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3395,13 +3395,6 @@
     githubId = 32903896;
     keys = [ { fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976"; } ];
   };
-  benesim = {
-    name = "Benjamin Isbarn";
-    email = "benjamin.isbarn@gmail.com";
-    github = "BeneSim";
-    githubId = 29384538;
-    keys = [ { fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02"; } ];
-  };
   bengsparks = {
     email = "benjamin.sparks@protonmail.com";
     github = "bengsparks";
diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 199b59c61614..d445b132f94a 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -62,7 +62,6 @@ buildGoModule {
     description = "Photoprism's backend";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      benesim
       ipetkov
     ];
   };
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index f62a6cf3c792..191222f423e6 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -33,7 +33,6 @@ buildNpmPackage {
     description = "Photoprism's frontend";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      benesim
       ipetkov
     ];
   };
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 646062501c4e..efad9122e9d4 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Personal Photo Management powered by Go and Google TensorFlow";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      benesim
       ipetkov
     ];
     mainProgram = "photoprism";
