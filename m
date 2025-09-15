From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.wheel-filename: 1.4.2 -> 2.1.0
Date: Mon, 15 Sep 2025 03:52:00 +0000
Message-ID: <443053.patch.3f2ce85e4cdb@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/3f2ce85e4cdb27dcce92b6d7227b5b5aeaf742f3
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wheelodex/wheel-filename/releases/tag/v2.1.0

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/wheel-filename/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wheel-filename/default.nix b/pkgs/development/python-modules/wheel-filename/default.nix
index 8f0df391cf01..a1de0648a25a 100644
--- a/pkgs/development/python-modules/wheel-filename/default.nix
+++ b/pkgs/development/python-modules/wheel-filename/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "wheel-filename";
-  version = "1.4.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jwodder";
     repo = "wheel-filename";
     tag = "v${version}";
-    hash = "sha256-KAuUrrSq6HJAy+5Gj6svI4M6oV6Fsle1A79E2q2FKW8=";
+    hash = "sha256-YlJ3mQoaNY7wiLzADLZuTET5i37e/zn2S7n9dOdcE0E=";
   };
 
   build-system = [ hatchling ];
