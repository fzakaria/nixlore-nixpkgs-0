From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] datalab: add ngi team to leaf dependencies
Date: Fri, 14 Aug 2026 09:58:22 +0000
Message-ID: <552605.patch.956cef4e6eeb@nixpkgs.nixlore.dev>
In-Reply-To: <552605@nixpkgs.nixlore.dev>
References: <552605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552605/commits/956cef4e6eeb53a649583671ab8c8143244988f0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intersphinx-registry/default.nix | 1 +
 pkgs/development/python-modules/jupyterlite-core/default.nix     | 1 +
 pkgs/development/python-modules/jupyterlite-sphinx/default.nix   | 1 +
 pkgs/development/python-modules/sphinx-gallery/default.nix       | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/intersphinx-registry/default.nix b/pkgs/development/python-modules/intersphinx-registry/default.nix
index e5a010563f6a..a2c7d3ca3e84 100644
--- a/pkgs/development/python-modules/intersphinx-registry/default.nix
+++ b/pkgs/development/python-modules/intersphinx-registry/default.nix
@@ -78,5 +78,6 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "intersphinx-registry";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index 42ef3224589b..fe3e552791e2 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -51,5 +51,6 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "jupyter-lite";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
index c318f164e451..b5d584802208 100644
--- a/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-sphinx/default.nix
@@ -81,5 +81,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/jupyterlite/jupyterlite-sphinx/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
   };
 })
diff --git a/pkgs/development/python-modules/sphinx-gallery/default.nix b/pkgs/development/python-modules/sphinx-gallery/default.nix
index 67dcad4afd97..357ad1e3d6ff 100644
--- a/pkgs/development/python-modules/sphinx-gallery/default.nix
+++ b/pkgs/development/python-modules/sphinx-gallery/default.nix
@@ -130,5 +130,6 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "sphinx_gallery_py2jupyter";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
   };
 })
