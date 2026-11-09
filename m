From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-inspection: 0.4.4 -> 0.4.5
Date: Mon, 09 Nov 2026 19:08:29 +0000
Message-ID: <585647.patch.37e3f07eb52d@nixpkgs.nixlore.dev>
In-Reply-To: <585647@nixpkgs.nixlore.dev>
References: <585647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585647/commits/37e3f07eb52da2d8cf17f371b01d54bf5caba426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/typing-inspection/compare/v0.4.4...v0.4.5

Changelog: https://github.com/pydantic/typing-inspection/blob/v0.4.5/HISTORY.md
---
 pkgs/development/python-modules/typing-inspection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typing-inspection/default.nix b/pkgs/development/python-modules/typing-inspection/default.nix
index 7a0433c2054c..163e10242d84 100644
--- a/pkgs/development/python-modules/typing-inspection/default.nix
+++ b/pkgs/development/python-modules/typing-inspection/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "typing-inspection";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "typing-inspection";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VqRn+m+7McD9gNy1SaDG5DqUFqBdId2vLcAPB41mMu8=";
+    hash = "sha256-MrvBeB9HmtPKMh8RuketTBykmxp9PW7ft3h2qMwSVKM=";
   };
 
   build-system = [ hatchling ];
