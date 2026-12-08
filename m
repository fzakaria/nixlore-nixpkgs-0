From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy: 2.1.8 -> 2.1.10
Date: Tue, 08 Dec 2026 00:28:04 +0000
Message-ID: <599027.patch.93b4167f163a@nixpkgs.nixlore.dev>
In-Reply-To: <599027@nixpkgs.nixlore.dev>
References: <599027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599027/commits/93b4167f163abc8ef1a9b69bf4bfa1909aed10ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sqlalchemy/sqlalchemy/compare/rel_2_1_8...rel_2_1_10

Changelog: https://github.com/sqlalchemy/sqlalchemy/releases/tag/rel_2_1_10
---
 pkgs/development/python-modules/sqlalchemy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index fcb62d29e9b7..23e53f236fea 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlalchemy";
-  version = "2.1.8";
+  version = "2.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlalchemy";
     repo = "sqlalchemy";
     tag = "rel_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-azDNNsWfL36jZusWs0AhCDYE6lYleNZjN+ycQ1jwArM=";
+    hash = "sha256-28MGAUsqG+lZmTTocQC9379NIHkBgztrHav82Uyz+7Y=";
   };
 
   postPatch = ''
