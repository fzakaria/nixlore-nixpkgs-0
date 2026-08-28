From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.appthreat-vulnerability-db: 6.7.2 -> 7.0.0
Date: Fri, 28 Aug 2026 15:02:25 +0000
Message-ID: <557430.patch.6a2624551ec6@nixpkgs.nixlore.dev>
In-Reply-To: <557430@nixpkgs.nixlore.dev>
References: <557430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557430/commits/6a2624551ec6979d4a22a1110101952b4cfbf974
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppThreat/vulnerability-db/compare/v6.7.2...v7.0.0

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v7.0.0
---
 .../python-modules/appthreat-vulnerability-db/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 006d637e9ad3..74043f07f2a1 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.2";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XgVOq8+U2FrhL3lauwyk7onSojtbfxWPmGySLD4qCPA=";
+    hash = "sha256-HSqpgSRTVzW3pMVPoFBGPuEEo6x99Yqo9RI7i6SkkJU=";
   };
 
   pythonRelaxDeps = [
