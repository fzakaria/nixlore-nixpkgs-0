From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-webtest: 0.1.4 -> 0.1.6
Date: Thu, 28 Aug 2025 07:50:31 +0000
Message-ID: <437825.patch.f356714daff7@nixpkgs.nixlore.dev>
In-Reply-To: <437825@nixpkgs.nixlore.dev>
References: <437825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437825/commits/f356714daff7b7bb0e34d095074d8aeadf25ea04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-webtest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-webtest/default.nix b/pkgs/development/python-modules/flask-webtest/default.nix
index 416a7684c064..9f145f10f12b 100644
--- a/pkgs/development/python-modules/flask-webtest/default.nix
+++ b/pkgs/development/python-modules/flask-webtest/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "flask-webtest";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
 
   # Pypi tarball doesn't include version.py
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "level12";
     repo = "flask-webtest";
     tag = version;
-    hash = "sha256-4USNT6HYh49v+euCePYkL1gR6Ul8C0+/xanuYGxKpfM=";
+    hash = "sha256-wcEc9j62bQXAmXczsunITQP3sU040d6Ws8cz0w7+5r4=";
   };
 
   build-system = [ setuptools ];
