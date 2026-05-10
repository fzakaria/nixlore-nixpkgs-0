From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove hedning
Date: Sun, 10 May 2026 16:37:30 +0000
Message-ID: <518768.patch.1120f1fcc2a6@nixpkgs.nixlore.dev>
In-Reply-To: <518768@nixpkgs.nixlore.dev>
References: <518768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518768/commits/1120f1fcc2a62abf37fca348833d30bf14369789
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 6 ------
 pkgs/by-name/eg/egl-wayland/package.nix          | 5 +----
 pkgs/by-name/eg/eglexternalplatform/package.nix  | 5 +----
 pkgs/by-name/ni/nix-bash-completions/package.nix | 5 +----
 pkgs/by-name/ni/nix-zsh-completions/package.nix  | 1 -
 5 files changed, 3 insertions(+), 19 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 42042f843c7b..24fa2e09202c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10687,12 +10687,6 @@
     githubId = 2427959;
     name = "Hector Jusforgues";
   };
-  hedning = {
-    email = "torhedinbronner@gmail.com";
-    github = "hedning";
-    githubId = 71978;
-    name = "Tor Hedin Brønner";
-  };
   heel = {
     email = "parizhskiy@gmail.com";
     github = "HeeL";
diff --git a/pkgs/by-name/eg/egl-wayland/package.nix b/pkgs/by-name/eg/egl-wayland/package.nix
index c16988d026a0..0b22acd905c8 100644
--- a/pkgs/by-name/eg/egl-wayland/package.nix
+++ b/pkgs/by-name/eg/egl-wayland/package.nix
@@ -70,9 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/egl-wayland/";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = with lib.maintainers; [
-      hedning
-      ccicnce113424
-    ];
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
   };
 })
diff --git a/pkgs/by-name/eg/eglexternalplatform/package.nix b/pkgs/by-name/eg/eglexternalplatform/package.nix
index c8ac9db06298..cca65eb0cf2a 100644
--- a/pkgs/by-name/eg/eglexternalplatform/package.nix
+++ b/pkgs/by-name/eg/eglexternalplatform/package.nix
@@ -40,9 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/eglexternalplatform";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = with lib.maintainers; [
-      hedning
-      ccicnce113424
-    ];
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
   };
 })
diff --git a/pkgs/by-name/ni/nix-bash-completions/package.nix b/pkgs/by-name/ni/nix-bash-completions/package.nix
index 0504a7612224..689eb2a0e694 100644
--- a/pkgs/by-name/ni/nix-bash-completions/package.nix
+++ b/pkgs/by-name/ni/nix-bash-completions/package.nix
@@ -60,10 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Bash completions for Nix, NixOS, and NixOps";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      hedning
-      ncfavier
-    ];
+    maintainers = with lib.maintainers; [ ncfavier ];
     # Set a lower priority such that Nix wins in case of conflicts.
     priority = 10;
   };
diff --git a/pkgs/by-name/ni/nix-zsh-completions/package.nix b/pkgs/by-name/ni/nix-zsh-completions/package.nix
index 61cf1a8dc867..2cd61a54d2f4 100644
--- a/pkgs/by-name/ni/nix-zsh-completions/package.nix
+++ b/pkgs/by-name/ni/nix-zsh-completions/package.nix
@@ -37,7 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       olejorgenb
-      hedning
       ma27
     ];
   };
