From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.lxml-html-clean: 0.4.3 -> 0.4.4
Date: Fri, 01 May 2026 10:20:13 +0000
Message-ID: <515369.patch.9dae218b4c28@nixpkgs.nixlore.dev>
In-Reply-To: <515369@nixpkgs.nixlore.dev>
References: <515369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515369/commits/9dae218b4c28df7520c0b6ce4e5e254f1e7374ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fedora-python/lxml_html_clean/compare/0.4.3...0.4.4

Changelog: https://github.com/fedora-python/lxml_html_clean/blob/0.4.4/CHANGES.rst
---
 pkgs/development/python-modules/lxml-html-clean/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 12de281f9a14..b1c677511de1 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "lxml-html-clean";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fedora-python";
     repo = "lxml_html_clean";
     tag = version;
-    hash = "sha256-pMZgECts7QqddI76EHnEDhQ0IoR/yioQXTqcg1npCOA=";
+    hash = "sha256-mToWK2Cc2cfBmEqcL5z61WydQUb78TWZDGGLR9kNliA=";
   };
 
   build-system = [ setuptools ];
