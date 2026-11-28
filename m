From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] peakperf: 1.17-unstable-2024-10-07 -> 1.17-unstable-2026-04-05
Date: Sat, 28 Nov 2026 19:45:05 +0000
Message-ID: <594689.patch.8c69bc5cf0bd@nixpkgs.nixlore.dev>
In-Reply-To: <594689@nixpkgs.nixlore.dev>
References: <594689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594689/commits/8c69bc5cf0bd7bb4882bae35770a47ed085be001
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pe/peakperf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
index caf3317728a6..f453348de53d 100644
--- a/pkgs/by-name/pe/peakperf/package.nix
+++ b/pkgs/by-name/pe/peakperf/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "peakperf";
-  version = "1.17-unstable-2024-10-07";
+  version = "1.17-unstable-2026-04-05";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Dr-Noob";
     repo = "peakperf";
-    rev = "289c8a2f58eb51712d346d5c993b3c1d136bf031";
-    hash = "sha256-CoGWj+zskcv8caFjhy55GKTKqFq2y1/nMjiVc6TzU1c=";
+    rev = "ebb5c632bd10ca6e5971a19e6975b94eea418838";
+    hash = "sha256-ILClzqjjQmk0Quk27XYMH5Dq6hQg+YHNscQwwxF2JI4=";
   };
 
   nativeBuildInputs = [
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preVersionCheck = ''
-    export version=1.17
+    export version=1.18
   '';
 
   doInstallCheck = true;
