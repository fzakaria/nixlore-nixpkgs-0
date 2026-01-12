From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librecad: fix hash
Date: Mon, 12 Jan 2026 17:59:42 +0000
Message-ID: <479433.patch.9dd85203b733@nixpkgs.nixlore.dev>
In-Reply-To: <479433@nixpkgs.nixlore.dev>
References: <479433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479433/commits/9dd85203b733e9e85d6c8a313491b4ca80c9d3a6
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LibreCAD/LibreCAD/compare/9969a210248a895623930126b4f84e4e19de49a2...1598766fbd8d9ffe9ace21f17d049faa6d6288f9
https://github.com/LibreCAD/LibreCAD/issues/2439
---
 pkgs/by-name/li/librecad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librecad/package.nix b/pkgs/by-name/li/librecad/package.nix
index 0224e63fed6a..8ca3008eddf8 100644
--- a/pkgs/by-name/li/librecad/package.nix
+++ b/pkgs/by-name/li/librecad/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "LibreCAD";
     repo = "LibreCAD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s9QA0YC91aziFxgnSeH4+XtQu18cSiRc0B15tyyF8b0=";
+    hash = "sha256-pun0mMCIsL8XfFlP14EkpBitNHL4OKezPfAF17D9pLg=";
   };
 
   buildInputs = [
