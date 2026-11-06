From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlyre: 1.14.0 -> 1.14.1
Date: Fri, 06 Nov 2026 09:16:17 +0000
Message-ID: <583936.patch.c47bfa2a9c90@nixpkgs.nixlore.dev>
In-Reply-To: <583936@nixpkgs.nixlore.dev>
References: <583936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583936/commits/c47bfa2a9c90ffb661315ce7eb9f40979d701882
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TeXlyre/texlyre/releases/tag/v0.14.1
Diff: https://github.com/TeXlyre/texlyre/compare/v0.14.0...v0.14.1

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 3f4a858118cf4534412edae4cdd772eb6ae11337)
---
 pkgs/by-name/te/texlyre/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
index d48501cbde12..020ec13cd736 100644
--- a/pkgs/by-name/te/texlyre/package.nix
+++ b/pkgs/by-name/te/texlyre/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "texlyre";
-  version = "0.14.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "TeXlyre";
     repo = "texlyre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XcrdxinWdC4FL+4Dxx6yZR7Ahsdhb2tkdEzO6KSt12M=";
+    hash = "sha256-JS4j+TXexPO1Ye/Sz0fxWGjaBjIqrA60F3a4VRUL2kE=";
   };
 
-  npmDepsHash = "sha256-EaSimh+e8/yfh3UzjEUDKFn51D8oA91oz+62sDfEmCY=";
+  npmDepsHash = "sha256-MNJo0A6y1PaifgpiFLyeVS2B6mBuDO9tjZFlZXGU9sQ=";
 
   postPatch = ''
     sed -i 's/"version": ".*"/"version": "${finalAttrs.version}"/' package.json
