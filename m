From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.subarulink: 0.7.19 -> 0.7.21
Date: Wed, 05 Aug 2026 07:42:04 +0000
Message-ID: <549430.patch.8771dbc7504d@nixpkgs.nixlore.dev>
In-Reply-To: <549430@nixpkgs.nixlore.dev>
References: <549430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549430/commits/8771dbc7504d1d6c7db7c7b7af6c55bd5de500ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/G-Two/subarulink/compare/v0.7.19...v0.7.21

Changelog: https://github.com/G-Two/subarulink/releases/tag/v0.7.21
---
 pkgs/development/python-modules/subarulink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index f6a7d7056211..449b1c794328 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "subarulink";
-  version = "0.7.19";
+  version = "0.7.21";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "G-Two";
     repo = "subarulink";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+huEDrcMjCMUKnzL0wfqnpVjIm8zebV3qAq4OWLZ+GU=";
+    hash = "sha256-l0mHtdbUOoxJZtALDG0MMkp8wRvn2oT/OBOdOi3HKjI=";
   };
 
   build-system = [ setuptools ];
