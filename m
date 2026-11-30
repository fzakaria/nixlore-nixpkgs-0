From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: 1.5.4 -> 1.6.0
Date: Mon, 30 Nov 2026 20:54:13 +0000
Message-ID: <595791.patch.aa94c30a6115@nixpkgs.nixlore.dev>
In-Reply-To: <595791@nixpkgs.nixlore.dev>
References: <595791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595791/commits/aa94c30a611569c359803026fe8451c277c93c50
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stoatchat/for-desktop/compare/v1.5.4...v1.6.0

Changelog: https://github.com/stoatchat/for-desktop/releases/tag/v1.6.0
(cherry picked from commit 6c65cdf4e71ce33c462e14632e208a50e3988d27)
---
 pkgs/by-name/st/stoat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 8127ced50379..ebde3949979f 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -23,14 +23,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stoat-desktop";
-  version = "1.5.4";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "stoatchat";
     repo = "for-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ouC+90Ulra+qbZbW4TeDS4IZraFULo+U/wKRYBwWR04=";
+    hash = "sha256-WqoEk/tLoxWU2ofyJ3o14XY2lqdBZpHPMKfZ9AI5dEE=";
   };
 
   postPatch = ''
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     fetcherVersion = 4;
     pnpm = pnpm_11;
-    hash = "sha256-ETP0S3H0MSzu7+5WvqnYGup2Nt4OJxQBMPUf7so92OU=";
+    hash = "sha256-DvSlM26E2Bbv7cwchxeh3QbAaSx2D+8V0hAh7Eb2/Aw=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
