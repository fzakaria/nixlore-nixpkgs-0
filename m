From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/94] python3Packages.ring-doorbell: 0.9.13 -> 0.9.14
Date: Sun, 01 Mar 2026 11:34:12 +0000
Message-ID: <495495.patch.881313dec22a@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/881313dec22a548c70477aa15be92b63244499a6
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tchellomello/python-ring-doorbell/blob/0.9.14/CHANGELOG.md
---
 pkgs/development/python-modules/ring-doorbell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ring-doorbell/default.nix b/pkgs/development/python-modules/ring-doorbell/default.nix
index 6f6895e10506..d89595d526d4 100644
--- a/pkgs/development/python-modules/ring-doorbell/default.nix
+++ b/pkgs/development/python-modules/ring-doorbell/default.nix
@@ -23,13 +23,13 @@
 
 buildPythonPackage rec {
   pname = "ring-doorbell";
-  version = "0.9.13";
+  version = "0.9.14";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ring_doorbell";
     inherit version;
-    hash = "sha256-M8lHODHdWXLvrDbQMeEgGaQMYCXicHTQta+XjJxSQlM=";
+    hash = "sha256-M99nwMuo0OziuJpNzuZgK69HtE+/wbOgheij1UwBaRc=";
   };
 
   patches = [
