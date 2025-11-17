From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bip32: 3.4 -> 5.0
Date: Mon, 17 Nov 2025 08:46:56 +0000
Message-ID: <462522.patch.baced976afa4@nixpkgs.nixlore.dev>
In-Reply-To: <462522@nixpkgs.nixlore.dev>
References: <462522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462522/commits/baced976afa42c7c15fd36a52a5e99e694a5faa2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bip32/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bip32/default.nix b/pkgs/development/python-modules/bip32/default.nix
index ea8e22a52cc6..4d7c00430a9c 100644
--- a/pkgs/development/python-modules/bip32/default.nix
+++ b/pkgs/development/python-modules/bip32/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "bip32";
-  version = "3.4";
+  version = "5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "darosior";
     repo = "python-bip32";
     rev = version;
-    hash = "sha256-o8UKR17XDWp1wTWYeDL0DJY+D11YI4mg0UuGEAPkHxE=";
+    hash = "sha256-QO1gS9bx/eQPaLuB1ZNZuXj4DmeO4/La2hG9NCXjd+4=";
   };
 
   pythonRelaxDeps = [ "coincurve" ];
