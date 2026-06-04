From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.executor: migrate to pyproject
Date: Thu, 04 Jun 2026 19:09:59 +0000
Message-ID: <528079.patch.1dfa19f60f8f@nixpkgs.nixlore.dev>
In-Reply-To: <528079@nixpkgs.nixlore.dev>
References: <528079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528079/commits/1dfa19f60f8fe8167e8f098c75b5b76a42b47721
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/executor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/executor/default.nix b/pkgs/development/python-modules/executor/default.nix
index 685b9ffa6b81..94629f6b0f43 100644
--- a/pkgs/development/python-modules/executor/default.nix
+++ b/pkgs/development/python-modules/executor/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "executor";
   version = "23.2";
-  format = "setuptools";
+  pyproject = true;
 
   # pipes is removed in python 3.13
   disabled = pythonAtLeast "3.13";
