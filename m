From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nocaselist: remove six
Date: Fri, 04 Sep 2026 15:18:47 +0000
Message-ID: <559930.patch.e47cc79d9d4a@nixpkgs.nixlore.dev>
In-Reply-To: <559930@nixpkgs.nixlore.dev>
References: <559930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559930/commits/e47cc79d9d4a710dbcfc0ccb426820102fa0adf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nocaselist/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nocaselist/default.nix b/pkgs/development/python-modules/nocaselist/default.nix
index 23ccb28a03e5..c086f967d673 100644
--- a/pkgs/development/python-modules/nocaselist/default.nix
+++ b/pkgs/development/python-modules/nocaselist/default.nix
@@ -5,7 +5,6 @@
   pytestCheckHook,
   setuptools,
   setuptools-scm,
-  six,
   typing-extensions,
 }:
 
@@ -24,10 +23,7 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
-  dependencies = [
-    six
-    typing-extensions
-  ];
+  dependencies = [ typing-extensions ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
