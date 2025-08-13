From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysmarlaapi: 0.9.1 -> 0.9.2
Date: Wed, 13 Aug 2025 06:54:05 +0000
Message-ID: <433296.patch.d6cce38c7040@nixpkgs.nixlore.dev>
In-Reply-To: <433296@nixpkgs.nixlore.dev>
References: <433296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433296/commits/d6cce38c70403ef291ff01b1cd64f374cf01b65c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Explicatis-GmbH/pysmarlaapi/compare/refs/tags/0.9.1...refs/tags/0.9.2

Changelog: https://github.com/Explicatis-GmbH/pysmarlaapi/releases/tag/0.9.2
---
 pkgs/development/python-modules/pysmarlaapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmarlaapi/default.nix b/pkgs/development/python-modules/pysmarlaapi/default.nix
index 556eba660d9e..694d5c6fd076 100644
--- a/pkgs/development/python-modules/pysmarlaapi/default.nix
+++ b/pkgs/development/python-modules/pysmarlaapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysmarlaapi";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Explicatis-GmbH";
     repo = "pysmarlaapi";
     tag = version;
-    hash = "sha256-218FEHZsJ+t/60e7j8adb1gABAF2TGR5BN6EHvlMpmA=";
+    hash = "sha256-UNI0T9YVvtfPJJQIA04ofZ42ZvYo7Kli3+snY5RlVBU=";
   };
 
   build-system = [ flit-core ];
