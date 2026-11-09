From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-automodapi: fix build
Date: Mon, 09 Nov 2026 11:12:52 +0000
Message-ID: <585392.patch.103cba7ed3d8@nixpkgs.nixlore.dev>
In-Reply-To: <585392@nixpkgs.nixlore.dev>
References: <585392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585392/commits/103cba7ed3d8b020621fad8f286a78af8d01267c
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-automodapi/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
index e6811d802edb..90da6c3e4aed 100644
--- a/pkgs/development/python-modules/sphinx-automodapi/default.nix
+++ b/pkgs/development/python-modules/sphinx-automodapi/default.nix
@@ -21,8 +21,7 @@ buildPythonPackage rec {
     owner = "astropy";
     repo = "sphinx-automodapi";
     tag = "v${version}";
-    hash = "sha256-u7paD0W7sqUaW9A630AG5jjnX6CJT6PhrQtthQvlXhA=";
-    leaveDotGit = true;
+    hash = "sha256-GQWZl9KsofeCQkpNXENSsmNtKXlnYImlK2E4J8hDRnw=";
   };
 
   build-system = [ setuptools-scm ];
