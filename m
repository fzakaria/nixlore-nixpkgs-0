From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.25.3 -> 0.25.3-unstable-2026-10-23
Date: Wed, 21 Oct 2026 23:09:21 +0000
Message-ID: <577099.patch.b6f9c3fa2367@nixpkgs.nixlore.dev>
In-Reply-To: <577099@nixpkgs.nixlore.dev>
References: <577099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577099/commits/b6f9c3fa2367b18b929ef6ef11d2492311a154f8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FreeTubeApp/FreeTube/compare/v0.25.3-beta...59cdc37fe76128732a65d7567bb4a1141f87dd76
---
 pkgs/by-name/fr/freetube/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index d107619ecfee..d283688a5f31 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -9,27 +9,27 @@
   nodejs,
   pnpmConfigHook,
   pnpmBuildHook,
-  pnpm_10,
+  pnpm_11,
   makeShellWrapper,
   copyDesktopItems,
   darwin,
-  electron_42,
+  electron_44,
   nixosTests,
 }:
 let
   description = "Open Source YouTube app for privacy";
-  pnpm = pnpm_10;
-  electron = electron_42;
+  pnpm = pnpm_11;
+  electron = electron_44;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.25.3";
+  version = "0.25.3-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
-    tag = "v${finalAttrs.version}-beta";
-    hash = "sha256-eaf10W8dBMJDlqOFd57hsqQqRcBOYAMavLrfmkuRbSw=";
+    rev = "59cdc37fe76128732a65d7567bb4a1141f87dd76";
+    hash = "sha256-C8/UCKfENOekXLNYCPwfERW3qmIaFGjd/5iAa2/mPTc=";
   };
 
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-rsgDxK6X2EzgPwIb9A9I+STkKI882i8jDuL4pO5kJHU=";
+    hash = "sha256-lr79nLk/zdKlE9fmmmipp1jqLqJu1oPjXGP4JFuWNts=";
   };
 
   nativeBuildInputs = [
