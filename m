From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strawberry-django: 0.86.0 -> 0.86.4
Date: Sat, 28 Feb 2026 05:46:52 +0000
Message-ID: <495102.patch.bdb4f684ca6f@nixpkgs.nixlore.dev>
In-Reply-To: <495102@nixpkgs.nixlore.dev>
References: <495102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495102/commits/bdb4f684ca6f9604b03c66c438332edbdf7a9969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-django/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index 15fd5d2b9313..ad5b9fa43682 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.86.0";
+  version = "0.86.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = version;
-    hash = "sha256-pWhYJsfUxfK8FH9jSPWhd2P89AVYM5Z3wA2OlU6XLRo=";
+    hash = "sha256-W9yyHqA4DVlkij1UKZcA6H+/4OKvpDqd+bVjI86Q25Y=";
   };
 
   postPatch = ''
