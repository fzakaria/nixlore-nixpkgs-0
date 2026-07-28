From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copyparty: 1.20.18 -> 1.20.19
Date: Tue, 28 Jul 2026 02:42:15 +0000
Message-ID: <546528.patch.b215905338df@nixpkgs.nixlore.dev>
In-Reply-To: <546528@nixpkgs.nixlore.dev>
References: <546528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546528/commits/b215905338dfa4ddad7bdf793544a6ef6738752d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/9001/copyparty/compare/v1.20.18...v1.20.19
Changelog: https://github.com/9001/copyparty/releases/tag/v1.20.19
Fixes: GHSA-phv8-wgjp-g4p9
(cherry picked from commit b58ac64f4211d2d3574e137d0f0fe0775ee95af8)
---
 pkgs/by-name/co/copyparty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copyparty/package.nix b/pkgs/by-name/co/copyparty/package.nix
index 0c30e8233d48..de361a6f91fd 100644
--- a/pkgs/by-name/co/copyparty/package.nix
+++ b/pkgs/by-name/co/copyparty/package.nix
@@ -71,11 +71,11 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "copyparty${nameSuffix}";
-  version = "1.20.18";
+  version = "1.20.19";
 
   src = fetchurl {
     url = "https://github.com/9001/copyparty/releases/download/v${version}/copyparty-${version}.tar.gz";
-    hash = "sha256-6hNHouMLQmEoKsRgnJuER2ipJe7XF6yK8f+HqKMmUI4=";
+    hash = "sha256-g02X1jdXXLmy1TBSeQtlEvRisyQd/0ic9kFTnvYk/Ww=";
   };
 
   pyproject = true;
