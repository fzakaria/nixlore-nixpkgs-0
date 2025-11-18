From: =?utf-8?q?Dani=C3=ABl_van_Noord?= <13665637+DanielNoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove html5lib from check phase dependencies
Date: Tue, 18 Nov 2025 21:17:49 +0000
Message-ID: <463002.patch.25a8dee445a3@nixpkgs.nixlore.dev>
In-Reply-To: <463002@nixpkgs.nixlore.dev>
References: <463002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463002/commits/25a8dee445a341972d27f37a21bc90dfa81ce934
X-GitHub-Login: DanielNoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed 'html5lib' from the check phase dependencies.
---
 pkgs/development/python-modules/sphinx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 36d8c62176e8..bba4b8fcab5a 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -33,7 +33,6 @@
   # check phase
   defusedxml,
   filelock,
-  html5lib,
   pytestCheckHook,
   pytest-xdist,
   typing-extensions,
