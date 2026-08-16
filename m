From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.rdflib: 7.5.0 -> 7.6.0
Date: Sun, 16 Aug 2026 22:53:43 +0000
Message-ID: <553463.patch.d7cac41c76a6@nixpkgs.nixlore.dev>
In-Reply-To: <553463@nixpkgs.nixlore.dev>
References: <553463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553463/commits/d7cac41c76a6215ed136ddd975450a90a844842b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RDFLib/rdflib/compare/7.5.0...7.6.0

Changelog: https://github.com/RDFLib/rdflib/blob/7.6.0/CHANGELOG.md
---
 pkgs/development/python-modules/rdflib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index af9c31f30eec..1fd40eebaa30 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "rdflib";
-  version = "7.5.0";
+  version = "7.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RDFLib";
     repo = "rdflib";
     tag = version;
-    hash = "sha256-jZ5mbTz/ra/ZHAFyMmtqaM4RZw851gfTCBCRuPcGeYA=";
+    hash = "sha256-05p7KSAymRn7KBIyKcgarAeUlMMku/DHfEg4HfZ3Llw=";
   };
 
   build-system = [ poetry-core ];
