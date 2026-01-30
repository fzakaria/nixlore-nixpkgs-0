From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.pysiaalarm: 3.1.1 -> 3.2.2
Date: Fri, 30 Jan 2026 00:32:56 +0000
Message-ID: <485189.patch.aa20e16a9c22@nixpkgs.nixlore.dev>
In-Reply-To: <485189@nixpkgs.nixlore.dev>
References: <485189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485189/commits/aa20e16a9c223fba8f0eade4f486ec31ed4cbb2b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/eavanvalkenburg/pysiaalarm/releases/tag/v3.2.2
---
 pkgs/development/python-modules/pysiaalarm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysiaalarm/default.nix b/pkgs/development/python-modules/pysiaalarm/default.nix
index 64053f27e3e0..54d8d569008b 100644
--- a/pkgs/development/python-modules/pysiaalarm/default.nix
+++ b/pkgs/development/python-modules/pysiaalarm/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "pysiaalarm";
-  version = "3.1.1";
+  version = "3.2.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-q42bsBeAwU9lt7wtYGFJv23UBND+aMXZJlSWyTfZDQE=";
+    hash = "sha256-9icZnEpSaezVj9EH5s1u2mB2h9jP/oZcpkVE0WFM4W8=";
   };
 
   postPatch = ''
