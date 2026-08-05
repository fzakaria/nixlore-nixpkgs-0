From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyais: 3.1.0 -> 3.2.0
Date: Wed, 05 Aug 2026 07:39:19 +0000
Message-ID: <549428.patch.fdf79652dbd8@nixpkgs.nixlore.dev>
In-Reply-To: <549428@nixpkgs.nixlore.dev>
References: <549428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549428/commits/fdf79652dbd8a90c07c1c2e0f5c810de18ff3d30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/M0r13n/pyais/compare/v3.1.0...v3.2.0

Changelog: https://github.com/M0r13n/pyais/blob/v3.2.0/CHANGELOG.txt
---
 pkgs/development/python-modules/pyais/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyais/default.nix b/pkgs/development/python-modules/pyais/default.nix
index 11f37d21dcc7..9fab72d023b8 100644
--- a/pkgs/development/python-modules/pyais/default.nix
+++ b/pkgs/development/python-modules/pyais/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyais";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "M0r13n";
     repo = "pyais";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jc96CjFP/phTnwaP7OWOIxdpYf1iBk4n5mKXdWoMvws=";
+    hash = "sha256-GDj3AZlpYkLRPsn0XBKy33BGOvxIRL0L0yqUYyT91tI=";
   };
 
   __darwinAllowLocalNetworking = true;
