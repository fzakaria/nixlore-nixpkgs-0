From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylamarzocco: 2.5.2 -> 2.5.6
Date: Mon, 09 Nov 2026 09:50:00 +0000
Message-ID: <585350.patch.bce6ce619d18@nixpkgs.nixlore.dev>
In-Reply-To: <585350@nixpkgs.nixlore.dev>
References: <585350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585350/commits/bce6ce619d18d4aad8fc1bd607b7a1d1f355767f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/pylamarzocco/compare/v2.5.2...v2.5.6

Changelog: https://github.com/zweckj/pylamarzocco/releases/tag/v2.5.6
---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index 673da688f8a7..b01d6ef0f745 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylamarzocco";
-  version = "2.5.2";
+  version = "2.5.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U4YkqrdPTGlvVEvd37bUwtjBiZn+9N1M0eybVhrAVB0=";
+    hash = "sha256-DidQTryqHainXf7by9oOI8g8sArPdsa6+YhJMbO/4QA=";
   };
 
   build-system = [ setuptools ];
