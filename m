From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] ungit: 1.5.28 -> 1.5.30
Date: Thu, 16 Apr 2026 10:30:27 +0000
Message-ID: <510553.patch.6e1cdefe66e5@nixpkgs.nixlore.dev>
In-Reply-To: <510553@nixpkgs.nixlore.dev>
References: <510553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510553/commits/6e1cdefe66e52f06e51a625a9f2fcecc7b55acb3
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/ungit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/ungit/package.nix b/pkgs/by-name/un/ungit/package.nix
index c5eedfb02c73..cdfb62c6f878 100644
--- a/pkgs/by-name/un/ungit/package.nix
+++ b/pkgs/by-name/un/ungit/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "ungit";
-  version = "1.5.28";
+  version = "1.5.30";
 
   src = fetchFromGitHub {
     owner = "FredrikNoren";
     repo = "ungit";
     rev = "v${version}";
-    hash = "sha256-zLc+qzbbaQs6Y3NJFHupxyZ0QfuM/VW97dFESR+5dVQ=";
+    hash = "sha256-P1B+MuiqJ621My1teYMDUD7hID2BsHchb24DIsXB9gU=";
   };
 
-  npmDepsHash = "sha256-pYOBdCb6G24JBGWOhd4fyVEEUn19D9t/GxjjIi/2ya0=";
+  npmDepsHash = "sha256-cybFoGLZYmcVg1nQ4s8CqhVDpA4zR74B+qwM0fpuIsI=";
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = true;
