From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.devialet: 1.5.7 -> 1.6.0
Date: Sat, 28 Nov 2026 09:01:29 +0000
Message-ID: <594508.patch.e76f38d317d3@nixpkgs.nixlore.dev>
In-Reply-To: <594508@nixpkgs.nixlore.dev>
References: <594508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594508/commits/e76f38d317d37b6545ad665a0ed5175620992511
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwestenberg/devialet/compare/v1.5.7...v1.6.0

Changelog: https://github.com/fwestenberg/devialet/releases/tag/v1.6.0
---
 pkgs/development/python-modules/devialet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devialet/default.nix b/pkgs/development/python-modules/devialet/default.nix
index c4e96fe3ed78..fbdf130e6e78 100644
--- a/pkgs/development/python-modules/devialet/default.nix
+++ b/pkgs/development/python-modules/devialet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "devialet";
-  version = "1.5.7";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fwestenberg";
     repo = "devialet";
     tag = "v${version}";
-    hash = "sha256-HmTiHa7DEmjARaYn7/OoGotnTirE7S7zXLK/TfHdEAg=";
+    hash = "sha256-5SOaVPSl3pmCV3t6687e+pjTrOrWV5RiOMW06WYDFaQ=";
   };
 
   build-system = [ setuptools ];
