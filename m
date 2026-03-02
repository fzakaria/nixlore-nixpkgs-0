From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.modelsearch: relax django-tasks
Date: Mon, 02 Mar 2026 03:02:12 +0000
Message-ID: <495689.patch.15dbdea6b515@nixpkgs.nixlore.dev>
In-Reply-To: <495689@nixpkgs.nixlore.dev>
References: <495689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495689/commits/15dbdea6b5154f3786f66d6e7886f23897bdfc02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modelsearch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/modelsearch/default.nix b/pkgs/development/python-modules/modelsearch/default.nix
index 142199c417d3..c79c336e1405 100644
--- a/pkgs/development/python-modules/modelsearch/default.nix
+++ b/pkgs/development/python-modules/modelsearch/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "django-tasks"
+  ];
   dependencies = [
     django
     django-tasks
