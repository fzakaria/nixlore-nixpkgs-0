From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.39 -> 2.2.41
Date: Fri, 13 Nov 2026 20:47:45 +0000
Message-ID: <587834.patch.b011e8a2b799@nixpkgs.nixlore.dev>
In-Reply-To: <587834@nixpkgs.nixlore.dev>
References: <587834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587834/commits/b011e8a2b79912c78dc3e124316fd6523fb0bfc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.2.39...2.2.41

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.2.41/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index cebfc866424e..8cb2ced70bab 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.39";
+  version = "2.2.41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-OqLQVZD4WVB4GqYlrGRG5HD4DMXAIvLk/aewP3N3g+A=";
+    hash = "sha256-uz+5+DuGKWH8b78dGQXExn6+I3VK0bQlCM88K0VGyUA=";
   };
 
   build-system = [ setuptools ];
