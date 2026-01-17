From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/65] python3Packages.flask-mongoengine: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:39 +0000
Message-ID: <481065.patch.48f7c9fe61d6@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/48f7c9fe61d6e228022933221b633b95cb2b381e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-mongoengine/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index 1d81c726ae23..10b3531a71d1 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -7,10 +7,8 @@
   flask-wtf,
   markupsafe,
   mongoengine,
-  pythonOlder,
   setuptools,
   setuptools-scm,
-  typing-extensions,
   wtforms,
 }:
 
@@ -38,8 +36,7 @@ buildPythonPackage rec {
     flask
     flask-wtf
     mongoengine
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
+  ];
 
   optional-dependencies = {
     wtf = [
