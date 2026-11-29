From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mysqlclient: 2.3.0 -> 2.3.2
Date: Sun, 29 Nov 2026 03:06:26 +0000
Message-ID: <594857.patch.350023489e23@nixpkgs.nixlore.dev>
In-Reply-To: <594857@nixpkgs.nixlore.dev>
References: <594857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594857/commits/350023489e2313154d50344e11b7db485b1d8c15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mysqlclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
index c4ff396e9eef..0288f6b73567 100644
--- a/pkgs/development/python-modules/mysqlclient/default.nix
+++ b/pkgs/development/python-modules/mysqlclient/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mysqlclient";
-  version = "2.3.0";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyMySQL";
     repo = "mysqlclient";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-15FN6XY8dcw51YNBALD6JQD/nejLuMyDZx9uHK6NU1k=";
+    hash = "sha256-1+Q2JXKruqryNKdX2Pde+lFH9U9lHFfAFFh3N/jrohw=";
   };
 
   build-system = [ setuptools ];
