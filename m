From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-compat: drop maintainership
Date: Tue, 09 Dec 2025 14:46:50 +0000
Message-ID: <469308.patch.6a4b5dcd0582@nixpkgs.nixlore.dev>
In-Reply-To: <469308@nixpkgs.nixlore.dev>
References: <469308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469308/commits/6a4b5dcd05828d856836593d24ee2d7a4638a2f1
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed maintainer from ansible-compat package.
---
 pkgs/development/python-modules/ansible-compat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 5961055bf89f..de2a7f1f76f5 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -86,6 +86,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ansible/ansible-compat";
     changelog = "https://github.com/ansible/ansible-compat/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dawidd6 ];
+    maintainers = [ ];
   };
 }
