From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.yt-dlp-ejs: 0.4.0 -> 0.5.0
Date: Sun, 22 Feb 2026 01:05:12 +0000
Message-ID: <492908.patch.483b6c434604@nixpkgs.nixlore.dev>
In-Reply-To: <492908@nixpkgs.nixlore.dev>
References: <492908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492908/commits/483b6c4346048ac869ac0c5058efa7cc1650c6ed
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/ejs/releases/tag/0.5.0
Diff: https://github.com/yt-dlp/ejs/compare/0.4.0...0.5.0
---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index ad015a8fbcf3..b7241e724303 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yt-dlp-ejs";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
     tag = version;
-    hash = "sha256-/qq069SD7ESg+7pK4PC1EGLLI8zqjWUse7cArN4YuXE=";
+    hash = "sha256-mn0JpJQNCzDwNr0L1tit2B1Iwz2x3KNHi8Um3khfrHs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
