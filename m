From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3.pkgs.sphinx-toolbox: add missing roman dependency
Date: Sun, 01 Mar 2026 20:56:20 +0000
Message-ID: <495609.patch.2dec8dfc39dd@nixpkgs.nixlore.dev>
In-Reply-To: <495609@nixpkgs.nixlore.dev>
References: <495609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495609/commits/2dec8dfc39dd4b2db6cc78ff1096437533d8dfbe
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-toolbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-toolbox/default.nix b/pkgs/development/python-modules/sphinx-toolbox/default.nix
index 6621e979bad2..82328a7efd23 100644
--- a/pkgs/development/python-modules/sphinx-toolbox/default.nix
+++ b/pkgs/development/python-modules/sphinx-toolbox/default.nix
@@ -11,6 +11,7 @@
   dict2css,
   filelock,
   html5lib,
+  roman,
   ruamel-yaml,
   sphinx-autodoc-typehints,
   sphinx-jinja2-compat,
@@ -48,6 +49,7 @@ buildPythonPackage (finalAttrs: {
     dict2css
     filelock
     html5lib
+    roman
     ruamel-yaml
     sphinx-autodoc-typehints
     sphinx-jinja2-compat
