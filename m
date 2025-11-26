From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgw-pib: 1.5.6 -> 1.6.0
Date: Wed, 26 Nov 2025 21:12:28 +0000
Message-ID: <465377.patch.63e536768b4b@nixpkgs.nixlore.dev>
In-Reply-To: <465377@nixpkgs.nixlore.dev>
References: <465377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465377/commits/63e536768b4beba0a5e8d84730e21897410b3b40
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/imgw-pib/compare/1.5.6...1.6.0

Changelog: https://github.com/bieniu/imgw-pib/releases/tag/1.6.0
---
 pkgs/development/python-modules/imgw-pib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imgw-pib/default.nix b/pkgs/development/python-modules/imgw-pib/default.nix
index dcb54f9878e1..c9e298c41a93 100644
--- a/pkgs/development/python-modules/imgw-pib/default.nix
+++ b/pkgs/development/python-modules/imgw-pib/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "imgw-pib";
-  version = "1.5.6";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "imgw-pib";
     tag = version;
-    hash = "sha256-U1kC8+614U00LZbomx4bqf5pR/ZZDGx3u3bmUHZaDJ4=";
+    hash = "sha256-OS9XmG8MjrlVUE6wtRe577in6gmJodKEclUz18I1Ud4=";
   };
 
   build-system = [ setuptools ];
