From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notcurses: 3.0.17 -> 3.0.18
Date: Sat, 05 Dec 2026 08:29:37 +0000
Message-ID: <597844.patch.8900ec8c78d2@nixpkgs.nixlore.dev>
In-Reply-To: <597844@nixpkgs.nixlore.dev>
References: <597844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597844/commits/8900ec8c78d2cabf10d720bafd28c7a138c0e66f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notcurses/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notcurses/package.nix b/pkgs/by-name/no/notcurses/package.nix
index 1faa5263eec1..5f39c58d61f4 100644
--- a/pkgs/by-name/no/notcurses/package.nix
+++ b/pkgs/by-name/no/notcurses/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "notcurses";
-  version = "3.0.17";
+  version = "3.0.18";
 
   src = fetchFromGitHub {
     owner = "dankamongmen";
     repo = "notcurses";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-HbyQmuxwfEWlSe/y6w0ZRui0NCFYb0SJh7YA6PC3jdY=";
+    sha256 = "sha256-S6YOVKPTetUolGYRSz+iDGyZiGan8DGp0f+cLWo6YdM=";
   };
 
   outputs = [
