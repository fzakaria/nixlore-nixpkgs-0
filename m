From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashunit: 0.40.0 -> 0.41.0
Date: Fri, 17 Jul 2026 19:23:41 +0000
Message-ID: <543029.patch.5c98961f8440@nixpkgs.nixlore.dev>
In-Reply-To: <543029@nixpkgs.nixlore.dev>
References: <543029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543029/commits/5c98961f8440ddad1409c28f13f57c4618a64900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashunit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bashunit/package.nix b/pkgs/by-name/ba/bashunit/package.nix
index 70cf5986acd0..c5f928598fec 100644
--- a/pkgs/by-name/ba/bashunit/package.nix
+++ b/pkgs/by-name/ba/bashunit/package.nix
@@ -17,13 +17,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bashunit";
-  version = "0.40.0";
+  version = "0.41.0";
 
   src = fetchFromGitHub {
     owner = "TypedDevs";
     repo = "bashunit";
     tag = finalAttrs.version;
-    hash = "sha256-7KH0zcoRPbY56h8FtJ0WbCqM2dSn/bklAPIthnktkpI=";
+    hash = "sha256-QwAC956QE9qw1nOXHACtvPZppr1Zy3epiQ3nnkzrLmo=";
     forceFetchGit = true; # needed to include the tests directory for the check phase
   };
 
