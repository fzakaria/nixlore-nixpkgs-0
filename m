From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.widlparser: 1.1.5 -> 1.4.0
Date: Sat, 23 Aug 2025 20:34:24 +0000
Message-ID: <436285.patch.4404e0ed1ffb@nixpkgs.nixlore.dev>
In-Reply-To: <436285@nixpkgs.nixlore.dev>
References: <436285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436285/commits/4404e0ed1ffb4a575dfbadf1baf2fbb9dbab640c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/widlparser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/widlparser/default.nix b/pkgs/development/python-modules/widlparser/default.nix
index 9b961c89a9a9..4ac8b869b443 100644
--- a/pkgs/development/python-modules/widlparser/default.nix
+++ b/pkgs/development/python-modules/widlparser/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "widlparser";
-  version = "1.1.5";
+  version = "1.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "plinss";
     repo = "widlparser";
     rev = "v${version}";
-    hash = "sha256-G5N29K0/ByfKwP1XfxZH9u/5x361JD/8qAD6eZaySnU=";
+    hash = "sha256-vYDldZH49GfNRjKh3x0DX05jYFOLQtA//7bw+B16O1M=";
   };
 
   build-system = [
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "widlparser" ];
 
-  # https://github.com/plinss/widlparser/blob/v1.1.5/.github/workflows/test.yml
+  # https://github.com/plinss/widlparser/blob/v1.4.0/.github/workflows/test.yml
   checkPhase = ''
     runHook preCheck
 
