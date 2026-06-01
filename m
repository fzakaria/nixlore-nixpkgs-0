From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytouchline-extended: 1.0.2 -> 1.1.2
Date: Mon, 01 Jun 2026 22:02:38 +0000
Message-ID: <526899.patch.596df9f79cb1@nixpkgs.nixlore.dev>
In-Reply-To: <526899@nixpkgs.nixlore.dev>
References: <526899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526899/commits/596df9f79cb1bd7552a62c07078b6d45d37447c2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brondum/pytouchline/compare/1.0.2...1.1.2

Changelog: https://github.com/brondum/pytouchline/releases/tag/1.1.2
---
 .../python-modules/pytouchline-extended/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index 218de257e548..253d59759187 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pytouchline-extended";
-  version = "1.0.2";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
     tag = version;
-    hash = "sha256-7F8VeLrMgo54LQWG4BzxL6EgvthssAjUO65HSkXd2sk=";
+    hash = "sha256-sIrHvC+IkJWgNksgS5lB4IFP37xggVypMLmGjjLlaVQ=";
   };
 
   postPatch = ''
