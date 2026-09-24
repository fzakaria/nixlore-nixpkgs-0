From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brother: 6.1.2 -> 6.2.0
Date: Thu, 24 Sep 2026 23:20:54 +0000
Message-ID: <566672.patch.f140b4fe39d4@nixpkgs.nixlore.dev>
In-Reply-To: <566672@nixpkgs.nixlore.dev>
References: <566672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566672/commits/f140b4fe39d42ebe79cbac0f771f79c3fe943f7a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bieniu/brother/releases/tag/6.2.0
---
 pkgs/development/python-modules/brother/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
index 3fe356f9f148..25a19c73008e 100644
--- a/pkgs/development/python-modules/brother/default.nix
+++ b/pkgs/development/python-modules/brother/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "brother";
-  version = "6.1.2";
+  version = "6.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "bieniu";
     repo = "brother";
     tag = version;
-    hash = "sha256-e7yBi7oGghPvdYiKYxodSeR+MQQHu5lCb3eERvXTXpQ=";
+    hash = "sha256-VMdKcm8XUqNL3W02G9fclBUYkNKHQQb1bq1ZhpiRYs8=";
   };
 
   nativeBuildInputs = [
