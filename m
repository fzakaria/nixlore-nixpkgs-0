From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] obs-replay-source: 1.8.1-unstable-2026-09-23 -> 1.8.2
Date: Sun, 06 Dec 2026 14:32:33 +0000
Message-ID: <598327.patch.a06a11cc3aaf@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327/commits/a06a11cc3aafda28d2d1a7bb73ef89fd20ca6d0e
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-replay-source/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
index 826331579cef..7dd91176f026 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-replay-source";
-  version = "1.8.1-unstable-2026-09-23";
+  version = "1.8.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-replay-source";
-    rev = "842a48eaf74fdaa2a3236ba30c42cf574359970f";
-    hash = "sha256-ZIG+jkq7TiZ+d+bektimPRg4E0YQPUjpowotDJHuigQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-sL9bbIoqLbRHunBw4OLdTkgF4S/H1B3afXJP/9dw7F0=";
   };
 
   nativeBuildInputs = [ cmake ];
