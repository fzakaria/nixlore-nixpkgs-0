From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: 1.30 -> 1.30.1
Date: Mon, 05 Oct 2026 01:49:41 +0000
Message-ID: <570346.patch.83a2567f2cff@nixpkgs.nixlore.dev>
In-Reply-To: <570346@nixpkgs.nixlore.dev>
References: <570346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570346/commits/83a2567f2cffd1623502de64069c230cca4ae12e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 969c1e0d2700..6c0620bb0716 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -57,13 +57,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "crun";
-  version = "1.30";
+  version = "1.30.1";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "crun";
     tag = finalAttrs.version;
-    hash = "sha256-MpckXLN6ZI2iICD4OeZpYoyRmAxA3QDgrUt+gU2S3Bo=";
+    hash = "sha256-SHhmtAySMkVCxPW++zThVEaO5zXoPTMbLqBZRm2CSDY=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
