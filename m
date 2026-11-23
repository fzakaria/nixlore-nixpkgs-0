From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.45 -> 2.2.46
Date: Mon, 23 Nov 2026 10:40:33 +0000
Message-ID: <592062.patch.e9b780e11777@nixpkgs.nixlore.dev>
In-Reply-To: <592062@nixpkgs.nixlore.dev>
References: <592062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592062/commits/e9b780e11777edfad2d8d26db65d0c3849d52758
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.2.45...2.2.46

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.2.46/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 3591809a1d42..84c02252f4f8 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.45";
+  version = "2.2.46";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-0jPxxJkc5+0P1WCRd8FI3DcZ21RVQy7a8G8qmiqvo3s=";
+    hash = "sha256-dSmIfiCXfs57q4Pwpso/1qqgqxW7+40mMVKE+xYCp8E=";
   };
 
   build-system = [ setuptools ];
