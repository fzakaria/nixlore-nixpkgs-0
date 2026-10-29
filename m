From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bottles-unwrapped: 67.4 -> 67.5
Date: Thu, 29 Oct 2026 18:28:23 +0000
Message-ID: <580630.patch.63e82076f29d@nixpkgs.nixlore.dev>
In-Reply-To: <580630@nixpkgs.nixlore.dev>
References: <580630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580630/commits/63e82076f29d7735f64bc5d683e53726a6bee650
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 00fc6b4ce4f0..6b315c6ee73c 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -27,6 +27,7 @@
   vulkan-tools,
   vmtouch,
   libportal-gtk4,
+  libsecret,
   obs-studio-plugins,
   libxml2,
   umu-launcher,
@@ -37,13 +38,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "67.4";
+  version = "67.5";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-Ohzsg/CTmk6ix+hATCncusmN5DqWHcw8jDP0dg67r4o=";
+    hash = "sha256-GKKSUwAZoe/4j4KmoT6TKasASZ/ahwfZLMTwK9eVLdM=";
   };
 
   patches = [
@@ -78,6 +79,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gtksourceview5
     libadwaita
     libportal-gtk4
+    libsecret
   ];
 
   propagatedBuildInputs =
