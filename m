From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recyclarr: 8.7.3 -> 8.8.0
Date: Mon, 26 Oct 2026 06:52:24 +0000
Message-ID: <579103.patch.ab673c9afb2d@nixpkgs.nixlore.dev>
In-Reply-To: <579103@nixpkgs.nixlore.dev>
References: <579103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579103/commits/ab673c9afb2d968b1db0bab836844add514df524
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recyclarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index b5495fdbac88..c733f639675e 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -9,13 +9,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "recyclarr";
-  version = "8.7.3";
+  version = "8.8.0";
 
   src = fetchFromGitHub {
     owner = "recyclarr";
     repo = "recyclarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rz74HG3ZykYtUoBodxKofpPtGaiKHnO+NoSf+wQmtk8=";
+    hash = "sha256-22xH9jYC1I6rnKExVc6Na5l39XksOruYVyBKeAvHeCs=";
   };
 
   projectFile = "src/Recyclarr.Cli/Recyclarr.Cli.csproj";
