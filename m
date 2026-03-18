From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.yt-dlp-ejs: 0.7.0 -> 0.8.0
Date: Wed, 18 Mar 2026 13:05:17 +0000
Message-ID: <501016.patch.2e639695debc@nixpkgs.nixlore.dev>
In-Reply-To: <501016@nixpkgs.nixlore.dev>
References: <501016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501016/commits/2e639695debc83544fb24dd631d6e0f9ae24df9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/ejs/releases/tag/0.8.0
Diff: https://github.com/yt-dlp/ejs/compare/0.7.0...0.8.0
(cherry picked from commit 5741e6be746a8a78ba9ac186ff597973ee4f95f0)
---
 pkgs/development/python-modules/yt-dlp-ejs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yt-dlp-ejs/default.nix b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
index 3fe00326e1b7..fb9f12c163cd 100644
--- a/pkgs/development/python-modules/yt-dlp-ejs/default.nix
+++ b/pkgs/development/python-modules/yt-dlp-ejs/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yt-dlp-ejs";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "ejs";
     tag = version;
-    hash = "sha256-6S6O2wXfD38iMbtqMB3WA25cJJoWQRZ7gx9cpKQVYpU=";
+    hash = "sha256-+tOA9sPk0BGJHFQCoAC8y5Bz3UcjgIPDQ8WDPkRlW5k=";
   };
 
   pnpmDeps = fetchPnpmDeps {
