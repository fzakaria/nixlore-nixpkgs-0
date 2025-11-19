From: "Haris" <git@haris.paris>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-compat: add maintainer HarisDotParis
Date: Wed, 19 Nov 2025 04:48:51 +0000
Message-ID: <463083.patch.6528b40e81cb@nixpkgs.nixlore.dev>
In-Reply-To: <463083@nixpkgs.nixlore.dev>
References: <463083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463083/commits/6528b40e81cbc01477bf7b773bc52b61ce2ccb24
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ansible-compat: add maintainer HarisDotParis
---
 pkgs/development/python-modules/ansible-compat/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 3e3bb16f84a6..c880463a9244 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -86,6 +86,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/ansible/ansible-compat";
     changelog = "https://github.com/ansible/ansible-compat/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dawidd6 ];
+    maintainers = with lib.maintainers; [
+      dawidd6
+      HarisDotParis
+    ];
   };
 }
