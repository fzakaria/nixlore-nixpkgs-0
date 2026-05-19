From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 1.12.39 -> 1.13.2
Date: Tue, 19 May 2026 20:52:38 +0000
Message-ID: <522064.patch.5c787a41bfff@nixpkgs.nixlore.dev>
In-Reply-To: <522064@nixpkgs.nixlore.dev>
References: <522064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522064/commits/5c787a41bfff028afb5681081760ddfb50d61395
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/1.12.39...1.13.2

Changelog: https://github.com/fastai/fastcore/blob/1.13.2/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index e2317d08a38c..c250a77f87dd 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "1.12.39";
+  version = "1.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastai";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-4pa0h+8V7E3CJtJguM/OhEK61OeK/+JKEL7fNsWIKek=";
+    hash = "sha256-ozwrr3ZPcvdVbJSXVMC8i3AgyEi2F2ELKn0dHlx1xZM=";
   };
 
   build-system = [ setuptools ];
