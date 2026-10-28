From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pip: 26.1.2 -> 26.2.2
Date: Wed, 28 Oct 2026 17:07:01 +0000
Message-ID: <580134.patch.4d188fa12c4a@nixpkgs.nixlore.dev>
In-Reply-To: <580134@nixpkgs.nixlore.dev>
References: <580134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580134/commits/4d188fa12c4a31deaa3cd0c5a8ddc6c6a26e96b2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pypa/pip/compare/26.1.2...26.2.2

Changelog: https://pip.pypa.io/en/stable/news/#v26-2-2
---
 pkgs/development/python-modules/pip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index e687a583c162..8caa13d01f54 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -36,14 +36,14 @@ let
 
   self = buildPythonPackage rec {
     pname = "pip";
-    version = "26.1.2";
+    version = "26.2.2";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pypa";
       repo = "pip";
       tag = version;
-      hash = "sha256-E53TU7LzGz+gpW1TCQUkSRMUif8mq702EgXdAVxtrGw=";
+      hash = "sha256-iH5O1kneYzoHpzbfgrJc/8gVr57CNX3/xpwel4ueNqE=";
     };
 
     postPatch = ''
