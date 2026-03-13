From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.yt-dlp-ejs: 0.5.0 -> 0.7.0
Date: Fri, 13 Mar 2026 16:30:10 +0000
Message-ID: <499605.patch.d0ea2ef267d5@nixpkgs.nixlore.dev>
In-Reply-To: <499605@nixpkgs.nixlore.dev>
References: <499605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499605/commits/d0ea2ef267d5eb0b0d5d3105e4e2872c66e8924d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yt-dlp/ejs/compare/0.5.0...0.7.0

Changelog: https://github.com/yt-dlp/ejs/releases/tag/0.7.0
(cherry picked from commit b8e8b8b73e71bca997480d2d27250dca366f9e64)
---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index b7241e724303..3fe00326e1b7 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yt-dlp-ejs";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
     tag = version;
-    hash = "sha256-mn0JpJQNCzDwNr0L1tit2B1Iwz2x3KNHi8Um3khfrHs=";
+    hash = "sha256-6S6O2wXfD38iMbtqMB3WA25cJJoWQRZ7gx9cpKQVYpU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
