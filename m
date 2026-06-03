From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.htmldate: 1.9.4 -> 1.10.0
Date: Wed, 03 Jun 2026 01:15:34 +0000
Message-ID: <527360.patch.aa1bd1d2c2b4@nixpkgs.nixlore.dev>
In-Reply-To: <527360@nixpkgs.nixlore.dev>
References: <527360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527360/commits/aa1bd1d2c2b49dd299a265512631298f1978d2dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmldate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/htmldate/default.nix b/pkgs/development/python-modules/htmldate/default.nix
index 08968d791213..adb22cd753b2 100644
--- a/pkgs/development/python-modules/htmldate/default.nix
+++ b/pkgs/development/python-modules/htmldate/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "htmldate";
-  version = "1.9.4";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adbar";
     repo = "htmldate";
     tag = "v${version}";
-    hash = "sha256-ZSHQgj6zXmLdqDQWGnh2l70iXzdohsxdAIQGDSBufIA=";
+    hash = "sha256-3qtksgzqcgWtUv81Aqeh0nTWYnH0PjPLG4NuYChbV0g=";
   };
 
   build-system = [ setuptools ];
