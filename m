From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrot: 1.12.1 -> 2.0.0
Date: Fri, 13 Nov 2026 09:57:01 +0000
Message-ID: <587587.patch.4ecf65cefc3c@nixpkgs.nixlore.dev>
In-Reply-To: <587587@nixpkgs.nixlore.dev>
References: <587587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587587/commits/4ecf65cefc3c01e31d43128165e2963f0a123361
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resurrecting-open-source-projects/scrot/compare/1.12.1...2.0.0

Changelog: https://github.com/resurrecting-open-source-projects/scrot/releases/tag/2.0.0
---
 pkgs/by-name/sc/scrot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index 61de0243034e..8a86b4dc1b30 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libxfixes,
   libxcomposite,
-  libxinerama,
+  libxrandr,
   pkg-config,
   libbsd,
   versionCheckHook,
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scrot";
-  version = "1.12.1";
+  version = "2.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "resurrecting-open-source-projects";
     repo = "scrot";
     tag = finalAttrs.version;
-    hash = "sha256-ExZH+bjpEvdbSYM8OhV+cyn4j+0YrHp5/b+HsHKAHCA=";
+    hash = "sha256-sxvopl04sMHyI3v2SH5O+QnlMneWThJKgFzYIe7t/58=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxcomposite
-    libxinerama
+    libxrandr
     libbsd
   ];
 
