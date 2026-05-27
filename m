From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.socid-extractor: 0.0.28 -> 0.1.0
Date: Wed, 27 May 2026 10:04:06 +0000
Message-ID: <524769.patch.23bd1a3ae7c2@nixpkgs.nixlore.dev>
In-Reply-To: <524769@nixpkgs.nixlore.dev>
References: <524769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524769/commits/23bd1a3ae7c239b611bcd7a3c97cef921872704f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soxoj/socid-extractor/compare/v0.0.28...v0.1.0

Changelog: https://github.com/soxoj/socid-extractor/blob/v0.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/socid-extractor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/socid-extractor/default.nix b/pkgs/development/python-modules/socid-extractor/default.nix
index 9a2c740ec7b9..55ff357ffd52 100644
--- a/pkgs/development/python-modules/socid-extractor/default.nix
+++ b/pkgs/development/python-modules/socid-extractor/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "socid-extractor";
-  version = "0.0.28";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "socid-extractor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eLdJw2teMG/DlG8F8p3nm+L2+iY1zD2QbNHjWAyjtPY=";
+    hash = "sha256-ZYLoHFyRnSHP3Od/cMOx690KFbJoEYK3cICjzbSfLm0=";
   };
 
   pythonRelaxDeps = [ "beautifulsoup4" ];
