From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.intellifire4py: 4.2.1 -> 4.4.0
Date: Wed, 11 Feb 2026 16:18:49 +0000
Message-ID: <489456.patch.42ec572da68a@nixpkgs.nixlore.dev>
In-Reply-To: <489456@nixpkgs.nixlore.dev>
References: <489456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489456/commits/42ec572da68ad5d35f98bbd8352f4dc6928c346a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeeftor/intellifire4py/compare/v4.2.1...v4.4.0

Changelog: https://github.com/jeeftor/intellifire4py/releases/tag/vv4.4.0
---
 pkgs/development/python-modules/intellifire4py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intellifire4py/default.nix b/pkgs/development/python-modules/intellifire4py/default.nix
index 552e054467ca..ba78fbfe46b8 100644
--- a/pkgs/development/python-modules/intellifire4py/default.nix
+++ b/pkgs/development/python-modules/intellifire4py/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "intellifire4py";
-  version = "4.2.1";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "intellifire4py";
     tag = "v${version}";
-    hash = "sha256-kCZkIR8SmrLTm86M87juV7oQ+O01AA4pzkBMnKCnbNA=";
+    hash = "sha256-WmjsbxeAAD5b88WDIWasfNkzoY+QO1hbvTVyFLQ7uBk=";
   };
 
   build-system = [ hatchling ];
