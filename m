From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazrs: 0.8.2 -> 0.9.0
Date: Sat, 21 Nov 2026 07:05:25 +0000
Message-ID: <591191.patch.4bbf0bf05245@nixpkgs.nixlore.dev>
In-Reply-To: <591191@nixpkgs.nixlore.dev>
References: <591191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591191/commits/4bbf0bf05245022d6974831180dfb7dea5b7bc3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazrs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lazrs/default.nix b/pkgs/development/python-modules/lazrs/default.nix
index cbc250ac8990..af819f18a974 100644
--- a/pkgs/development/python-modules/lazrs/default.nix
+++ b/pkgs/development/python-modules/lazrs/default.nix
@@ -6,13 +6,13 @@
 }:
 buildPythonPackage rec {
   pname = "lazrs";
-  version = "0.8.2";
+  version = "0.9.0";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gKMK0XmKn9WOhPI4yiP1ACVVuhZVPir+2vpr3klCKeI=";
+    hash = "sha256-al3+uiTaVURYBxL2h88lOfeXCSuqZh9L8Feh/6PIh0Y=";
   };
 
   nativeBuildInputs = [
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     inherit pname version;
-    hash = "sha256-FmNtH99Ky5ovusbzcvl68MyvtVGUG/pkjBYIVkz0VLc=";
+    hash = "sha256-cv3MzDsejgJGLVI3MQIVMFERNa1JQbLKGotPhFXi4do=";
   };
 
   pythonImportsCheck = [ "lazrs" ];
