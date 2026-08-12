From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bottles-unwrapped: remove unused dependencies
Date: Wed, 12 Aug 2026 16:04:46 +0000
Message-ID: <551930.patch.463771f568c0@nixpkgs.nixlore.dev>
In-Reply-To: <551930@nixpkgs.nixlore.dev>
References: <551930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551930/commits/463771f568c0d11cfe4b293feee540f9f81a572f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 0f9efcdae32f..00fc6b4ce4f0 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -10,7 +10,6 @@
   appstream-glib,
   desktop-file-utils,
   fvs2,
-  librsvg,
   gtk4,
   gtksourceview5,
   libadwaita,
@@ -27,7 +26,6 @@
   vkbasalt-cli,
   vulkan-tools,
   vmtouch,
-  libportal,
   libportal-gtk4,
   obs-studio-plugins,
   libxml2,
@@ -76,11 +74,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
-    librsvg
     gtk4
     gtksourceview5
     libadwaita
-    libportal
     libportal-gtk4
   ];
 
