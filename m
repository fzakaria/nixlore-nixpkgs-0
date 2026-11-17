From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.41 -> 2.2.44
Date: Tue, 17 Nov 2026 00:01:41 +0000
Message-ID: <589246.patch.59e339e1a30f@nixpkgs.nixlore.dev>
In-Reply-To: <589246@nixpkgs.nixlore.dev>
References: <589246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589246/commits/59e339e1a30fd3b792b9caa9cb062b860f87df61
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.2.41...2.2.44

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.2.44/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 8cb2ced70bab..f8ade84b0dce 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.41";
+  version = "2.2.44";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-uz+5+DuGKWH8b78dGQXExn6+I3VK0bQlCM88K0VGyUA=";
+    hash = "sha256-9KyiLzx83WOhXMXQKyrFro7evyM1kHMw/GbX4MVQCK0=";
   };
 
   build-system = [ setuptools ];
