From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] gpu-viewer: 4.05 -> 4.10
Date: Thu, 05 Feb 2026 16:52:42 +0000
Message-ID: <487343.patch.5ad749459ebd@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/5ad749459ebd62b1b4f5232070265067c4ca9fcc
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arunsivaramanneo/gpu-viewer/compare/v4.05...v4.10

Changelog: https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v4.10
---
 pkgs/by-name/gp/gpu-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
index cb9ee14c3708..499516d2fcad 100644
--- a/pkgs/by-name/gp/gpu-viewer/package.nix
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -29,14 +29,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gpu-viewer";
-  version = "4.05";
+  version = "4.10";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "arunsivaramanneo";
     repo = "gpu-viewer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B+tjIDpoItGKTm0R1Yj+hKYZCxncdQP7p6ijOA2EAgM=";
+    hash = "sha256-hzpJ0nmxqhI1bt5fB21eaeU8rEGCCzBnqUajjhOTCJk=";
   };
 
   nativeBuildInputs = [
