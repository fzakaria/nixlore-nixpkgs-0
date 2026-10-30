From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.fastcore: 2.2.33 -> 2.2.35
Date: Fri, 30 Oct 2026 09:01:53 +0000
Message-ID: <580874.patch.a8c796d457b1@nixpkgs.nixlore.dev>
In-Reply-To: <580874@nixpkgs.nixlore.dev>
References: <580874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580874/commits/a8c796d457b1d279df93e333b28a7aad59344eea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/2.2.33...2.2.35

Changelog: https://github.com/fastai/fastcore/blob/2.2.35/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index ca5d60da8d87..175240bc8dbb 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.33";
+  version = "2.2.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastai";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-hRKCMF22dlNYQBKAHKXt+J4lTRS5v966CoKxgBUWfSc=";
+    hash = "sha256-QreuO/k9vVT/cYWdmvfESO+CneRNTr1sKEwlcDcrPzY=";
   };
 
   build-system = [ setuptools ];
