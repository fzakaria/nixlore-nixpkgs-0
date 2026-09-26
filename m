From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/58] python3Packages.py7zr: correct license to LGPL-2.1-or-later
Date: Sat, 26 Sep 2026 23:29:17 +0000
Message-ID: <567277.patch.2ad4058340bc@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/2ad4058340bcba8e15fdefca0c6162811f6a8599
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py7zr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 9e8c075aba85..06a17b7e635b 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -79,7 +79,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/miurahr/py7zr/blob/v${version}/docs/Changelog.rst#v${
       builtins.replaceStrings [ "." ] [ "" ] version
     }";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       pitkling
       PopeRigby
