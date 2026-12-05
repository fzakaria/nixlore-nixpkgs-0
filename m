From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.flask-wtforms-htmx: don't use versioned wtforms
Date: Sat, 05 Dec 2026 14:30:49 +0000
Message-ID: <597949.patch.6d2f3052b086@nixpkgs.nixlore.dev>
In-Reply-To: <597949@nixpkgs.nixlore.dev>
References: <597949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597949/commits/6d2f3052b0868d047cf4f850126a6375e1f27845
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup on https://github.com/NixOS/nixpkgs/pull/581494#pullrequestreview-5907182303

(cherry picked from commit 19d536aebacc040e76236f0092c2fd8610513de9)
---
 pkgs/development/python-modules/flask-wtforms-htmx/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
index ad58e10d6ddf..107494af0156 100644
--- a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
+++ b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
@@ -5,7 +5,6 @@
   uv-build,
   flask,
   flask-wtf,
-  wtforms_3_3,
   wtforms-htmx,
   pytestCheckHook,
   pytest-xdist,
@@ -36,7 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     flask
-    (flask-wtf.override { wtforms = wtforms_3_3; })
+    flask-wtf
     wtforms-htmx
   ];
 
