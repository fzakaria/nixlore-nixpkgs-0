From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.3.3 -> 5.4.0
Date: Mon, 09 Nov 2026 10:56:48 +0000
Message-ID: <585386.patch.7d35294c3415@nixpkgs.nixlore.dev>
In-Reply-To: <585386@nixpkgs.nixlore.dev>
References: <585386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585386/commits/7d35294c34157ed98645de5d44b9d31e0b540380
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v5.3.3...v5.4.0

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v5.4.0
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 74ccbe215dda..830dc237b3be 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.3.3";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/Ued5ds3kw++kQt07z9p5SzYTSrV6G9IZAsjN9bxT8k=";
+    hash = "sha256-4sJAOozZ3t49LXvb0f+iqolOSXsQiC+R32Fo1XSoejY=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
