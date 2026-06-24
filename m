From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cyclopts: 4.18.0 -> 4.19.0
Date: Wed, 24 Jun 2026 09:31:22 +0000
Message-ID: <534876.patch.6f20c461aa49@nixpkgs.nixlore.dev>
In-Reply-To: <534876@nixpkgs.nixlore.dev>
References: <534876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534876/commits/6f20c461aa49c6fd23b2d19fcf652f62dfa59792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v4.18.0...v4.19.0

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v4.19.0
---
 pkgs/development/python-modules/cyclopts/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index f9a46fc29ed8..729d1701846e 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,16 +28,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.18.0";
+  version = "4.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gg1FrEXmx90U5vO6u0ttue+niswIuWrKYFpscAoaaKY=";
+    hash = "sha256-4BaCqqAKktw1hyde5OXfCsb35h2/s+p4In3APyAXWoQ=";
   };
 
+  pythonRelaxDeps = [ "rich-rst" ];
+
   build-system = [
     hatchling
     hatch-vcs
