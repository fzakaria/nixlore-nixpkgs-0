From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.presto-python-client: fix building
Date: Tue, 05 Aug 2025 11:06:56 +0000
Message-ID: <431136.patch.5eda3a402fd3@nixpkgs.nixlore.dev>
In-Reply-To: <431136@nixpkgs.nixlore.dev>
References: <431136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431136/commits/5eda3a402fd3111d37752675a08919e6e5a89176
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/presto-python-client/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/presto-python-client/default.nix b/pkgs/development/python-modules/presto-python-client/default.nix
index 1a02b277f178..d9541c08954b 100644
--- a/pkgs/development/python-modules/presto-python-client/default.nix
+++ b/pkgs/development/python-modules/presto-python-client/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   click,
-  future,
   httpretty,
   pytestCheckHook,
   requests,
@@ -28,7 +27,6 @@ buildPythonPackage rec {
 
   dependencies = [
     click
-    future
     requests
     requests-kerberos
     six
