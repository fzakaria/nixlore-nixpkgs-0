From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "todoman: disable failing test"
Date: Fri, 06 Feb 2026 16:14:09 +0000
Message-ID: <487674.patch.25ef3af73bf4@nixpkgs.nixlore.dev>
In-Reply-To: <487674@nixpkgs.nixlore.dev>
References: <487674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487674/commits/25ef3af73bf4cf98aeeedb9a7d3ca48396f9edb4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0541e260a4c59cf26f337242759259001a417864.
---
 pkgs/by-name/to/todoman/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index f16c5ea01aac..3abcd2678439 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -90,8 +90,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_xdg_existant"
     # Tests are sensitive to performance
     "test_sorting_fields"
-    # Test fails with urwid 3.0.4, but should work with 3.0.5 again
-    "test_todo_editor_list"
   ];
 
   pythonImportsCheck = [
