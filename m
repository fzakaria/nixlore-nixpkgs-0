From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.go2rtc-client: 0.2.1 -> 0.3.0
Date: Fri, 21 Nov 2025 23:27:10 +0000
Message-ID: <463875.patch.17a4dd8cd184@nixpkgs.nixlore.dev>
In-Reply-To: <463875@nixpkgs.nixlore.dev>
References: <463875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463875/commits/17a4dd8cd18413ca93d1f3e5eb57d75d3f518d8d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-go2rtc-client/compare/0.2.1...0.3.0

Changelog: https://github.com/home-assistant-libs/python-go2rtc-client/releases/tag/0.3.0
---
 pkgs/development/python-modules/go2rtc-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/go2rtc-client/default.nix b/pkgs/development/python-modules/go2rtc-client/default.nix
index 1638f63db509..3a269871b6c3 100644
--- a/pkgs/development/python-modules/go2rtc-client/default.nix
+++ b/pkgs/development/python-modules/go2rtc-client/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "go2rtc-client";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "python-go2rtc-client";
     tag = version;
-    hash = "sha256-d5N9IEmxCDKqDv4lD9tYyTPWtR6d86iCZzucx3Pbx7Y=";
+    hash = "sha256-TJl4797z1q4fbjTX7d+KyWJukn6SwMwGUsNzuQg8hmc=";
   };
 
   postPatch = ''
