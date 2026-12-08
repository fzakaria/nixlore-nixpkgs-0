From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: 2.5.2 -> 2.5.3
Date: Tue, 08 Dec 2026 23:06:18 +0000
Message-ID: <599623.patch.8edeefa92bdb@nixpkgs.nixlore.dev>
In-Reply-To: <599623@nixpkgs.nixlore.dev>
References: <599623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599623/commits/8edeefa92bdb7a565aaef5c0d16f576380f79f2c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry/compare/2.5.2...2.5.3

Changelog: https://github.com/python-poetry/poetry/blob/2.5.3/CHANGELOG.md
---
 pkgs/by-name/po/poetry/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index b5a95c8fb0ac..822e1dfc69f3 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.5.2";
+  version = "2.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-boHy+eZOqam44xwXNqMLMhP+Plzeaomb8SCvK78zI6k=";
+    hash = "sha256-1euysW3jNAUcok4O0+G20j9KMgv5Dc18C+CGUKAKCE4=";
   };
 
   build-system = [
