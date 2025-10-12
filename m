From: "Georgi Ivanov" <geflex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update-colima
Date: Sun, 12 Oct 2025 21:52:46 +0000
Message-ID: <451475.patch.c92ca0367dd4@nixpkgs.nixlore.dev>
In-Reply-To: <451475@nixpkgs.nixlore.dev>
References: <451475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451475/commits/c92ca0367dd415327fb457610555db4f2b3f95ca
X-GitHub-Login: gflex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update colima to v0.9.1
---
 pkgs/by-name/co/colima/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index e28197b411f0..bdbc3599ff74 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "colima";
-  version = "0.8.4";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "abiosoft";
     repo = "colima";
     tag = "v${version}";
-    hash = "sha256-TNq0lHNF6jwUqamJXYTxuF0Q9mfVwi8BaesQv87eRiE=";
+    hash = "sha256-H+hWmhj1raZun7oqDa2p/F1CEEdSzBFDaSSnNByM+Kw=";
     # We need the git revision
     leaveDotGit = true;
     postFetch = ''
