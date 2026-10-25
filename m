From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-inspection: 0.4.3 -> 0.4.4
Date: Sun, 25 Oct 2026 16:49:45 +0000
Message-ID: <578892.patch.4c8c971fd4c5@nixpkgs.nixlore.dev>
In-Reply-To: <578892@nixpkgs.nixlore.dev>
References: <578892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578892/commits/4c8c971fd4c551cd5b749a4eb03c7ad996cf47f5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/typing-inspection/compare/v0.4.3...v0.4.4

Changelog: https://github.com/pydantic/typing-inspection/blob/v0.4.4/HISTORY.md
---
 pkgs/development/python-modules/typing-inspection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typing-inspection/default.nix b/pkgs/development/python-modules/typing-inspection/default.nix
index f763f5f68778..7a0433c2054c 100644
--- a/pkgs/development/python-modules/typing-inspection/default.nix
+++ b/pkgs/development/python-modules/typing-inspection/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "typing-inspection";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "typing-inspection";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jNAMYV9mpUnClLOahQyLisBkOfELcmjKavKJgyxkQr4=";
+    hash = "sha256-VqRn+m+7McD9gNy1SaDG5DqUFqBdId2vLcAPB41mMu8=";
   };
 
   build-system = [ hatchling ];
