From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ascii-magic: 2.7.4 -> 2.7.5
Date: Sun, 25 Oct 2026 09:16:12 +0000
Message-ID: <578704.patch.ccf951357e30@nixpkgs.nixlore.dev>
In-Reply-To: <578704@nixpkgs.nixlore.dev>
References: <578704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578704/commits/ccf951357e30ca1e137e744d7cc5c7081cf12fab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LeandroBarone/python-ascii_magic/compare/v2.7.4...v2.7.5

Changelog: https://github.com/LeandroBarone/python-ascii_magic#changelog
---
 pkgs/development/python-modules/ascii-magic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ascii-magic/default.nix b/pkgs/development/python-modules/ascii-magic/default.nix
index 7975d183b84c..5ee519d18404 100644
--- a/pkgs/development/python-modules/ascii-magic/default.nix
+++ b/pkgs/development/python-modules/ascii-magic/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ascii-magic";
-  version = "2.7.4";
+  version = "2.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LeandroBarone";
     repo = "python-ascii_magic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-werCg7LW7MKMoYp/QxZU74MSc6WmscwWfvGRG4Dn60c=";
+    hash = "sha256-7Ek0+Gzpl49zdBX0hjW5bweIBDgzsyYu8/zuE08Egno=";
   };
 
   build-system = [ setuptools ];
