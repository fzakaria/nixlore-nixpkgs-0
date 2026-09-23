From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsce: 3.9.2 -> 4.0.0
Date: Wed, 23 Sep 2026 11:52:38 +0000
Message-ID: <566158.patch.9eb09b613292@nixpkgs.nixlore.dev>
In-Reply-To: <566158@nixpkgs.nixlore.dev>
References: <566158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566158/commits/9eb09b613292e126b326d9bfc487fe370e156d90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsce/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vsce/package.nix b/pkgs/by-name/vs/vsce/package.nix
index 816d6857d8e4..ece02b309444 100644
--- a/pkgs/by-name/vs/vsce/package.nix
+++ b/pkgs/by-name/vs/vsce/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vsce";
-  version = "3.9.2";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode-vsce";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DjPRSFXkw+MXDGjpWJGdp1bfptFdQEs5Djft2WyYK70=";
+    hash = "sha256-CC8J4EUNJeR86nT33sLNgzIMDNuIDjyA+eGRFwr7XH8=";
   };
 
-  npmDepsHash = "sha256-U5FTBunSvHDl1lCMNcTuPrVZw6YTbT3LCJfbc6E2Sys=";
+  npmDepsHash = "sha256-Bz/czwC6Xc7Y2XnzFOlaQjWJcxy6ER7UsmrmTIwnvvM=";
 
   postPatch = ''
     substituteInPlace package.json --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
