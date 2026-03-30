From: "sm-idk" <43745781+sm-idk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkrunfw: 5.1.0 -> 5.3.0
Date: Mon, 30 Mar 2026 16:22:47 +0000
Message-ID: <505042.patch.dc1d36d3bdde@nixpkgs.nixlore.dev>
In-Reply-To: <505042@nixpkgs.nixlore.dev>
References: <505042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505042/commits/dc1d36d3bddecd6008afe0864af6432e895c7cd7
X-GitHub-Login: sm-idk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/containers/libkrunfw/releases/tag/v5.3.0
Diff: https://github.com/containers/libkrunfw/compare/v5.1.0...v5.3.0
---
 pkgs/by-name/li/libkrunfw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
index ae029136b150..73120ed22c99 100644
--- a/pkgs/by-name/li/libkrunfw/package.nix
+++ b/pkgs/by-name/li/libkrunfw/package.nix
@@ -21,18 +21,18 @@ assert lib.elem variant [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrunfw" + lib.optionalString (variant != null) "-${variant}";
-  version = "5.1.0";
+  version = "5.3.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "libkrunfw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x9HQP+EqCteoCq2Sl/TQcfdzQC5iuE4gaSKe7tN5dAA=";
+    hash = "sha256-fhG/bP1HzmhyU2N+wnr1074WEGsD9RdTUUBhYUFpWlA=";
   };
 
   kernelSrc = fetchurl {
-    url = "mirror://kernel/linux/kernel/v6.x/linux-6.12.62.tar.xz";
-    hash = "sha256-E+LGhayPq13Zkt0QVzJVTa5RSu81DCqMdBjnt062LBM=";
+    url = "mirror://kernel/linux/kernel/v6.x/linux-6.12.76.tar.xz";
+    hash = "sha256-u7Q+g0xG5r1JpcKPIuZ5qTdENATh9lMgTUskkp862JY=";
   };
 
   postPatch = ''
