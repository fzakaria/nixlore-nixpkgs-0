From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x42-gmsynth: 0.6.2 -> 0.6.3
Date: Sun, 26 Oct 2025 12:37:01 +0000
Message-ID: <455831.patch.1c88591b4ace@nixpkgs.nixlore.dev>
In-Reply-To: <455831@nixpkgs.nixlore.dev>
References: <455831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455831/commits/1c88591b4aceba2d68aa1b6c215de0059025d369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x4/x42-gmsynth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x4/x42-gmsynth/package.nix b/pkgs/by-name/x4/x42-gmsynth/package.nix
index efe23304dae8..c7e77890c370 100644
--- a/pkgs/by-name/x4/x42-gmsynth/package.nix
+++ b/pkgs/by-name/x4/x42-gmsynth/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x42-gmsynth";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "x42";
     repo = "gmsynth.lv2";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-Fu/wCQY5fTvAWo18hhiQC9LZAUwi3WJfhgWLI0rgmKs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-js7c8d+yOjrRBs/xtHNfhXAcbiPX1PKFjHsThtEgzPQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
