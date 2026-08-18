From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.jaconv: 0.4.1 -> 0.5.0
Date: Tue, 18 Aug 2026 19:12:09 +0000
Message-ID: <554025.patch.3da5766637a0@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/3da5766637a0c1627034bda90cd9fb17342dd6a1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ikegami-yukino/jaconv/compare/v0.4.1...v0.5.0

Changelog: https://github.com/ikegami-yukino/jaconv/blob/v0.5.0/CHANGES.rst
---
 pkgs/development/python-modules/jaconv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaconv/default.nix b/pkgs/development/python-modules/jaconv/default.nix
index f461f81bcc56..22878eaf594d 100644
--- a/pkgs/development/python-modules/jaconv/default.nix
+++ b/pkgs/development/python-modules/jaconv/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "jaconv";
-  version = "0.4.1";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ikegami-yukino";
     repo = "jaconv";
     tag = "v${version}";
-    hash = "sha256-43sziwJ/SDdpLHJyGXyI5nXEofbos2W+NV7DlOpWWa8=";
+    hash = "sha256-W8vQsMcpsozPdYGFXZyka/8f9XXF3r+yR7qHkNZOhVI=";
   };
 
   build-system = [ setuptools ];
