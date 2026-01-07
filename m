From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.walrus: 0.9.5 -> 0.9.6
Date: Wed, 07 Jan 2026 09:43:06 +0000
Message-ID: <477682.patch.5aeae3b547dc@nixpkgs.nixlore.dev>
In-Reply-To: <477682@nixpkgs.nixlore.dev>
References: <477682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477682/commits/5aeae3b547dc19e2f405b5e62d1807ee73564c4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/walrus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
index feab6ef503b7..26fc48f38580 100644
--- a/pkgs/development/python-modules/walrus/default.nix
+++ b/pkgs/development/python-modules/walrus/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "walrus";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "coleifer";
     repo = "walrus";
     tag = version;
-    hash = "sha256-iZe0jqIzbGKjkhlVwJQXPz9UTBzLcnnO2IuKa3sHaMw=";
+    hash = "sha256-9YUN1OJKOmAHpMnM9gQ0J2sy/iYuadrT/fgH9d1RIZ8=";
   };
 
   build-system = [ setuptools ];
