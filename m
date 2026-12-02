From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown: 3.11.3 -> 3.11.4
Date: Wed, 02 Dec 2026 17:58:35 +0000
Message-ID: <596731.patch.f019da83dbdd@nixpkgs.nixlore.dev>
In-Reply-To: <596731@nixpkgs.nixlore.dev>
References: <596731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596731/commits/f019da83dbdd7036df60199c48946d96f90d4104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-Markdown/markdown/compare/3.11.3...3.11.4

Changelog: https://github.com/Python-Markdown/markdown/blob/3.11.4/docs/changelog.md
---
 pkgs/development/python-modules/markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index 6a3a79525fe5..16357ad4eec9 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "markdown";
-  version = "3.11.3";
+  version = "3.11.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
     tag = finalAttrs.version;
-    hash = "sha256-/fiTUTrBRmEEHJd92iRtTcyzf9dTouzVPEpPj1rYEdU=";
+    hash = "sha256-c0k64/gaYo+gqN3KuI8RH6/eS4domUcz35GaCo5YjJA=";
   };
 
   build-system = [ setuptools ];
