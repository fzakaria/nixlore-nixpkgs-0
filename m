From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matter-python-client: 1.4.0 -> 1.5.0
Date: Tue, 20 Oct 2026 17:00:51 +0000
Message-ID: <576473.patch.1cbd299f27c3@nixpkgs.nixlore.dev>
In-Reply-To: <576473@nixpkgs.nixlore.dev>
References: <576473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576473/commits/1cbd299f27c3ba4f1368c4a543c18b8b054ee016
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matter-js/matterjs-server/compare/v1.4.0...v1.5.0

Changelog: https://github.com/matter-js/matterjs-server/blob/v1.5.0/CHANGELOG.md
---
 .../python-modules/matter-python-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matter-python-client/default.nix b/pkgs/development/python-modules/matter-python-client/default.nix
index 040b2e2de3b6..d6e970fd1a98 100644
--- a/pkgs/development/python-modules/matter-python-client/default.nix
+++ b/pkgs/development/python-modules/matter-python-client/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "matter-python-client";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eJSDTg00H/G2pPdVC23HiLLjPA8n1vCpqpAZgtUXl78=";
+    hash = "sha256-JL68u1ANTv+vmR+nPWxlLspsZ50Gs7e8T4iMcgTr+uo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python_client";
