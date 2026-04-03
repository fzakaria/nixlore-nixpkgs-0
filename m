From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiopegelonline: 0.1.1 -> 0.1.2
Date: Fri, 03 Apr 2026 12:20:23 +0000
Message-ID: <506291.patch.4203c9abd453@nixpkgs.nixlore.dev>
In-Reply-To: <506291@nixpkgs.nixlore.dev>
References: <506291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506291/commits/4203c9abd453996671de9f78c65ba11560bc9207
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mib1185/aiopegelonline/releases/tag/v0.1.2
---
 pkgs/development/python-modules/aiopegelonline/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiopegelonline/default.nix b/pkgs/development/python-modules/aiopegelonline/default.nix
index f650ced57f15..cd63d132d14e 100644
--- a/pkgs/development/python-modules/aiopegelonline/default.nix
+++ b/pkgs/development/python-modules/aiopegelonline/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "aiopegelonline";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "aiopegelonline";
     tag = "v${version}";
-    hash = "sha256-kDz+q4Y6ImgXbY7OSC/PKXPtKdktixW+ee51xHMX9o4=";
+    hash = "sha256-uV4qVCj28wgraWmWhyqN98/SaVDJFuJ30ugViKrl2us=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==75.6.0" "setuptools"
+      --replace-fail "setuptools==82.0.1" "setuptools"
   '';
 
   build-system = [ setuptools ];
