From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.46 -> 2.2.49
Date: Thu, 26 Nov 2026 11:37:03 +0000
Message-ID: <593583.patch.9dcdcf427c5b@nixpkgs.nixlore.dev>
In-Reply-To: <593583@nixpkgs.nixlore.dev>
References: <593583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593583/commits/9dcdcf427c5b3ac7e1eb4b2500ab880409a48120
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.2.46...2.2.49

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.2.49/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 84c02252f4f8..b9ce71dd6bbb 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.46";
+  version = "2.2.49";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-dSmIfiCXfs57q4Pwpso/1qqgqxW7+40mMVKE+xYCp8E=";
+    hash = "sha256-jWWeHUTg3lriWZ1db1zsRyf4RKG6dZ0db1FOaLkfa9k=";
   };
 
   build-system = [ setuptools ];
