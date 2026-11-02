From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.sqliteschema: relax typepy dependency
Date: Mon, 02 Nov 2026 22:06:59 +0000
Message-ID: <582430.patch.f597976cfa90@nixpkgs.nixlore.dev>
In-Reply-To: <582430@nixpkgs.nixlore.dev>
References: <582430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582430/commits/f597976cfa90edd4787fd527882a9827e339f1a6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqliteschema/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
index 6cc3f851a95f..a98456c62332 100644
--- a/pkgs/development/python-modules/sqliteschema/default.nix
+++ b/pkgs/development/python-modules/sqliteschema/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [
+    "typepy"
+  ];
+
   dependencies = [
     mbstrdecoder
     tabledata
