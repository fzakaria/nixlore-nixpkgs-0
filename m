From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sone: 0.22.1 -> 0.23.0
Date: Mon, 02 Nov 2026 20:41:37 +0000
Message-ID: <582404.patch.589df9bbd0cc@nixpkgs.nixlore.dev>
In-Reply-To: <582404@nixpkgs.nixlore.dev>
References: <582404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582404/commits/589df9bbd0cc43cbed5682674c05d454c556fe97
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lullabyX/sone/releases/tag/v0.23.0
---
 pkgs/by-name/so/sone/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
index 70bd75edc9bd..4e93de5e3164 100644
--- a/pkgs/by-name/so/sone/package.nix
+++ b/pkgs/by-name/so/sone/package.nix
@@ -26,22 +26,22 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sone";
-  version = "0.22.1";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "lullabyX";
     repo = "sone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SIymtYbmu+aW5JRQR3HHfJk/I8feWVDOXJSeLDK93Hs=";
+    hash = "sha256-Q3hBiM+ogOlYI/jomCFKQEEY0EHQj2Z0yL/ymJxCKfk=";
   };
 
-  cargoHash = "sha256-Qeyg22j8JKFzzBxdvOeCFFn970DlANSOt9MAWlen4+I=";
+  cargoHash = "sha256-AyggbNkpBbvH9/EV9GCS7a9NvRXtiZ5Lf4ox22fXP/s=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-Yu1FBJv3jeHFBHX4StEe4UWGqPID7zTuvOpHjAye6hY=";
+    hash = "sha256-zaX+fsEWaNmgL2Ib3LG5+k2AYbJO/QexXnOtQeHaCDk=";
   };
 
   nativeBuildInputs = [
