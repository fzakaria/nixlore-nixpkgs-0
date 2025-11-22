From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.aiormq: 6.8.1 -> 6.9.2
Date: Sat, 22 Nov 2025 15:16:42 +0000
Message-ID: <464019.patch.500f49e60daa@nixpkgs.nixlore.dev>
In-Reply-To: <464019@nixpkgs.nixlore.dev>
References: <464019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464019/commits/500f49e60daa92215474451ad46a1533cceeb45e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/aiormq/compare/6.8.1...6.9.2

Changelog: https://github.com/mosquito/aiormq/releases/tag/6.9.2
---
 pkgs/development/python-modules/aiormq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
index 1565f4814b6b..d0aad1b713d1 100644
--- a/pkgs/development/python-modules/aiormq/default.nix
+++ b/pkgs/development/python-modules/aiormq/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "aiormq";
-  version = "6.8.1";
+  version = "6.9.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "mosquito";
     repo = "aiormq";
     tag = version;
-    hash = "sha256-3+PoDB5Owy8BWBUisX0i1mV8rqs5K9pBFQwup8vKxlg=";
+    hash = "sha256-ApwL3okhpc3Dtq4bfWCCnoikyRx+4zPI9XtJ+qPKQdg=";
   };
 
   nativeBuildInputs = [
