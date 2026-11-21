From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyyaml: 6.0.3 -> 6.0.4
Date: Sat, 21 Nov 2026 22:49:14 +0000
Message-ID: <591510.patch.332ac8eaba51@nixpkgs.nixlore.dev>
In-Reply-To: <591510@nixpkgs.nixlore.dev>
References: <591510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591510/commits/332ac8eaba5117435cf186976ae6723db31ea4ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yaml/pyyaml/compare/6.0.3...6.0.4

Changelog: https://github.com/yaml/pyyaml/blob/refs/tags/6.0.4/CHANGES
---
 pkgs/development/python-modules/pyyaml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
index e01e1eac095f..bbedc21c3a47 100644
--- a/pkgs/development/python-modules/pyyaml/default.nix
+++ b/pkgs/development/python-modules/pyyaml/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyyaml";
-  version = "6.0.3";
+  version = "6.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yaml";
     repo = "pyyaml";
     tag = version;
-    hash = "sha256-jUooIBp80cLxvdU/zLF0X8Yjrf0Yp9peYeiFjuV8AHA=";
+    hash = "sha256-7EKChsoRuDFyTlemqBNorX6IgoY4wD5n/4QzEMatL1o=";
   };
 
   build-system = [
