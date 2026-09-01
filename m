From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.readability-lxml: 0.8.4.1 -> 0.9
Date: Tue, 01 Sep 2026 17:52:33 +0000
Message-ID: <558868.patch.b26c0eb031cc@nixpkgs.nixlore.dev>
In-Reply-To: <558868@nixpkgs.nixlore.dev>
References: <558868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558868/commits/b26c0eb031cc5c7b5d87f429882fb3cdbc149241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/readability-lxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/readability-lxml/default.nix b/pkgs/development/python-modules/readability-lxml/default.nix
index 30453064016a..cc0b049ebcc2 100644
--- a/pkgs/development/python-modules/readability-lxml/default.nix
+++ b/pkgs/development/python-modules/readability-lxml/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "readability-lxml";
-  version = "0.8.4.1";
+  version = "0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "buriy";
     repo = "python-readability";
     rev = "${version}";
-    hash = "sha256-tL0OnvCrbrpBvcy+6RJ+u/BDdra+MnVT51DSAeYxJbc=";
+    hash = "sha256-N7f4PYwuTP5MSRw3xXm3lopZfKe6UHkSOJbUMeL5VBU=";
   };
 
   build-system = [ poetry-core ];
