From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] glitchtip: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:24 +0000
Message-ID: <586244.patch.1b3a1df070e2@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/1b3a1df070e25923453212205c01709cb8127da2
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/glitchtip.nix      | 1 -
 nixos/tests/glitchtip.nix                          | 1 -
 pkgs/by-name/gl/glitchtip/django-allauth-async.nix | 1 -
 pkgs/by-name/gl/glitchtip/frontend.nix             | 1 -
 pkgs/by-name/gl/glitchtip/glitchtip-rust.nix       | 1 -
 pkgs/by-name/gl/glitchtip/package.nix              | 1 -
 6 files changed, 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
index 9aa5b5466501..c2440473e9f4 100644
--- a/nixos/modules/services/web-apps/glitchtip.nix
+++ b/nixos/modules/services/web-apps/glitchtip.nix
@@ -23,7 +23,6 @@ in
 
 {
   meta.maintainers = with lib.maintainers; [
-    defelo
     felbinger
   ];
 
diff --git a/nixos/tests/glitchtip.nix b/nixos/tests/glitchtip.nix
index 149873726bef..649b152ac446 100644
--- a/nixos/tests/glitchtip.nix
+++ b/nixos/tests/glitchtip.nix
@@ -8,7 +8,6 @@ in
 {
   name = "glitchtip";
   meta.maintainers = with lib.maintainers; [
-    defelo
     felbinger
   ];
 
diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
index 13486dca5011..c2631afe6308 100644
--- a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
+++ b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
@@ -117,7 +117,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://allauth.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      defelo
       felbinger
     ];
   };
diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
index ccb9235ec6ee..01eedb31922d 100644
--- a/pkgs/by-name/gl/glitchtip/frontend.nix
+++ b/pkgs/by-name/gl/glitchtip/frontend.nix
@@ -60,7 +60,6 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      defelo
       felbinger
     ];
   };
diff --git a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
index 49673167c3a3..0a63614ccecc 100644
--- a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
+++ b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
@@ -38,7 +38,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      defelo
       felbinger
     ];
   };
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index a8af415f41cf..27e4706b88e7 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -155,7 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.com/glitchtip/glitchtip-backend/-/blob/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      defelo
       felbinger
     ];
     mainProgram = "glitchtip-manage";
