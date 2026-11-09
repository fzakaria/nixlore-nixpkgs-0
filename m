From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown: 3.11.2 -> 3.11.3
Date: Mon, 09 Nov 2026 19:00:36 +0000
Message-ID: <585638.patch.ef8c1a140d06@nixpkgs.nixlore.dev>
In-Reply-To: <585638@nixpkgs.nixlore.dev>
References: <585638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585638/commits/ef8c1a140d064a8e2e690e225567b7752a773855
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-Markdown/markdown/compare/3.11.2...3.11.3

Changelog: https://github.com/Python-Markdown/markdown/blob/3.11.3/docs/changelog.md
---
 pkgs/development/python-modules/markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index 0bcc9e52d6f2..6a3a79525fe5 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "markdown";
-  version = "3.11.2";
+  version = "3.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
     tag = finalAttrs.version;
-    hash = "sha256-3tgkMM0BlfmZWTEK+DoZsAMgjIj2KS/DvbqcOCD4rao=";
+    hash = "sha256-/fiTUTrBRmEEHJd92iRtTcyzf9dTouzVPEpPj1rYEdU=";
   };
 
   build-system = [ setuptools ];
