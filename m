From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fastspec: 0.2.7 -> 0.2.12
Date: Mon, 30 Nov 2026 08:59:23 +0000
Message-ID: <595474.patch.7c139b7af2a6@nixpkgs.nixlore.dev>
In-Reply-To: <595474@nixpkgs.nixlore.dev>
References: <595474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595474/commits/7c139b7af2a60cd3d53222e594baa003a7d5b9fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastspec/compare/0.2.7...0.2.12

Changelog: https://github.com/AnswerDotAI/fastspec/blob/refs/tags/0.2.12/CHANGELOG.md
---
 pkgs/development/python-modules/fastspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastspec/default.nix b/pkgs/development/python-modules/fastspec/default.nix
index f47669f9fa23..c36db13bcef3 100644
--- a/pkgs/development/python-modules/fastspec/default.nix
+++ b/pkgs/development/python-modules/fastspec/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastspec";
-  version = "0.2.7";
+  version = "0.2.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastspec";
     tag = finalAttrs.version;
-    hash = "sha256-vxP9u1VMDQgFnPk3Z7Ob5HNl1eYxyl5IOVEVC9LjmB4=";
+    hash = "sha256-HYe6+ZB7gAsXVG+ksFAw40lkXBtyFaKZfdUaLbJbNS8=";
   };
 
   build-system = [ setuptools ];
