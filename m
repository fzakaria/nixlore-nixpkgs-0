From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] python3Packages.python-xbox: 0.1.2 -> 0.1.3
Date: Wed, 04 Feb 2026 06:19:31 +0000
Message-ID: <486830.patch.f69cdb971608@nixpkgs.nixlore.dev>
In-Reply-To: <486830@nixpkgs.nixlore.dev>
References: <486830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486830/commits/f69cdb97160879929a1a99b6878129bfef9bcd3b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/python-xbox/compare/v0.1.2...v0.1.3

Changelog: https://github.com/tr4nt0r/python-xbox/releases/tag/v0.1.3
---
 pkgs/development/python-modules/python-xbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-xbox/default.nix b/pkgs/development/python-modules/python-xbox/default.nix
index e056254e11ec..0a4a40115ea8 100644
--- a/pkgs/development/python-modules/python-xbox/default.nix
+++ b/pkgs/development/python-modules/python-xbox/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "python-xbox";
-  version = "0.1.2";
+  version = "0.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "python-xbox";
     tag = "v${version}";
-    hash = "sha256-YP8iK7uGycwKlWwAUmfk3qXI+c6cddg9nQ4NMQF7wDQ=";
+    hash = "sha256-qSVUAjstTPIxpqF0eE4HhwvUf/Q9rD+pqw9CQUkF6ug=";
   };
 
   build-system = [
