From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-yakh: 0.4.1 -> 0.4.2
Date: Thu, 24 Sep 2026 16:42:02 +0000
Message-ID: <566574.patch.dba7768495c0@nixpkgs.nixlore.dev>
In-Reply-To: <566574@nixpkgs.nixlore.dev>
References: <566574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566574/commits/dba7768495c06b0cd28e764c81e08a36baf96011
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-yakh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-yakh/default.nix b/pkgs/development/python-modules/python-yakh/default.nix
index a3fba540022b..1f2fd185ef57 100644
--- a/pkgs/development/python-modules/python-yakh/default.nix
+++ b/pkgs/development/python-modules/python-yakh/default.nix
@@ -13,14 +13,14 @@
 buildPythonPackage rec {
   # NOTE that this is not https://pypi.org/project/yakh/
   pname = "python-yakh";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petereon";
     repo = "yakh";
     rev = "v${version}";
-    hash = "sha256-mXG0fit+0MLOkn2ezRzLboDGKxkES/T7kyWAfaF0EQQ=";
+    hash = "sha256-r+vDwiFnMJ+C4DhsbVhcKzVhAbFqDkRaaLcmuyN2XBY=";
   };
 
   build-system = [
