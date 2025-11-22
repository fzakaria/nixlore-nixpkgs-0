From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asdf-astropy: 0.8.0 -> 0.9.0
Date: Sat, 22 Nov 2025 14:38:41 +0000
Message-ID: <464013.patch.4f3a63a527be@nixpkgs.nixlore.dev>
In-Reply-To: <464013@nixpkgs.nixlore.dev>
References: <464013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464013/commits/4f3a63a527bec2130ad0bd12ffcafe594b9df659
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astropy/asdf-astropy/compare/0.8.0...0.9.0

Changelog: https://github.com/astropy/asdf-astropy/blob/0.9.0/CHANGES.rst
---
 pkgs/development/python-modules/asdf-astropy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index 92c8ce75b908..4f3afbb2f50c 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "asdf-astropy";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "asdf-astropy";
     tag = version;
-    hash = "sha256-CCLoG3zV34kmdGYN6RLi5u2v0RDvEqVN6VcdrX7L4uY=";
+    hash = "sha256-JYzC1dEnq1caNSPffWCgk7c3mgUERywP0ladS+RwEnk=";
   };
 
   build-system = [
