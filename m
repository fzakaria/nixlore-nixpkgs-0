From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] photoprism: explicitly list supported platforms
Date: Fri, 30 Oct 2026 23:31:21 +0000
Message-ID: <581188.patch.c84f2461995a@nixpkgs.nixlore.dev>
In-Reply-To: <581188@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188/commits/c84f2461995acc1b667e5aeb49445296c162ece3
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoprism/backend.nix  | 1 +
 pkgs/by-name/ph/photoprism/frontend.nix | 1 +
 pkgs/by-name/ph/photoprism/package.nix  | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
index 74fe9099ef77..7aa4853bb929 100644
--- a/pkgs/by-name/ph/photoprism/backend.nix
+++ b/pkgs/by-name/ph/photoprism/backend.nix
@@ -64,6 +64,7 @@ buildGoModule {
     homepage = "https://photoprism.app";
     description = "Photoprism's backend";
     license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       ipetkov
     ];
diff --git a/pkgs/by-name/ph/photoprism/frontend.nix b/pkgs/by-name/ph/photoprism/frontend.nix
index 5120ae923cd2..a3caf5a8e2dd 100644
--- a/pkgs/by-name/ph/photoprism/frontend.nix
+++ b/pkgs/by-name/ph/photoprism/frontend.nix
@@ -36,6 +36,7 @@ buildNpmPackage {
     homepage = "https://photoprism.app";
     description = "Photoprism's frontend";
     license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       ipetkov
     ];
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 0c63de009fab..5ec6c165553a 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://photoprism.app";
     description = "Personal Photo Management powered by Go and Google TensorFlow";
     license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       ipetkov
     ];
