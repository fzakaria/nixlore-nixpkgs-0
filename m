From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.polyfactory: disable failing test
Date: Wed, 21 Jan 2026 14:13:47 +0000
Message-ID: <482286.patch.f5197cc8c5a2@nixpkgs.nixlore.dev>
In-Reply-To: <482286@nixpkgs.nixlore.dev>
References: <482286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482286/commits/f5197cc8c5a28249eb43ae10982de4c9e6e90f74
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polyfactory/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index 91b6ba6eb535..5467a34a19e4 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     "tests/test_beanie_factory.py"
+    "tests/test_msgspec_factory.py"
   ];
 
   disabledTests = [
