From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.18 -> 2.3.19
Date: Fri, 04 Dec 2026 22:26:58 +0000
Message-ID: <597700.patch.dd3ad3009642@nixpkgs.nixlore.dev>
In-Reply-To: <597700@nixpkgs.nixlore.dev>
References: <597700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597700/commits/dd3ad3009642d417be4b18674fa9e5339ad36029
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.3.18...2.3.19

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.19/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 4ad085d26063..0a39d7059ae4 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.18";
+  version = "2.3.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-j4kmBLqWqqz7S6o1C8WSw5uMRWouE9MZQkqmssVTLT0=";
+    hash = "sha256-hqw3VzELQrBDzxW2cdj9ZCOfRYHGYS3YsmDAaGBctfc=";
   };
 
   build-system = [ setuptools ];
