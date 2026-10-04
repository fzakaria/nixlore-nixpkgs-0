From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyais: 3.2.3 -> 3.3.0
Date: Sun, 04 Oct 2026 15:44:49 +0000
Message-ID: <570202.patch.e5819935e6f6@nixpkgs.nixlore.dev>
In-Reply-To: <570202@nixpkgs.nixlore.dev>
References: <570202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570202/commits/e5819935e6f634bb1650fc0480a36d18866afb3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/M0r13n/pyais/compare/v3.2.3...v3.3.0

Changelog: https://github.com/M0r13n/pyais/blob/v3.3.0/CHANGELOG.txt
---
 pkgs/development/python-modules/pyais/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyais/default.nix b/pkgs/development/python-modules/pyais/default.nix
index 0e2539ddc86b..0530df34a485 100644
--- a/pkgs/development/python-modules/pyais/default.nix
+++ b/pkgs/development/python-modules/pyais/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyais";
-  version = "3.2.3";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "M0r13n";
     repo = "pyais";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kkMqAi6o2E5WZfQe8KsyUGH/yzabG8xvZfFMc06V56o=";
+    hash = "sha256-BO8ovPSmzJjLBhUAT+K6ETTihsPQg+x083TjpDInb2s=";
   };
 
   __darwinAllowLocalNetworking = true;
