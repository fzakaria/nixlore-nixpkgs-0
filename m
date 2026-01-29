From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.strawberry-django: 0.74.1 -> 0.75.1
Date: Thu, 29 Jan 2026 18:56:41 +0000
Message-ID: <485109.patch.7123f4434671@nixpkgs.nixlore.dev>
In-Reply-To: <485109@nixpkgs.nixlore.dev>
References: <485109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485109/commits/7123f4434671910fc19b2630dcc7b6815c2059a7
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strawberry-django/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index 777e3ebccbd2..b7b256cc71c7 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.74.1";
+  version = "0.75.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = version;
-    hash = "sha256-8T5lYM5JrxbeDCgvSGvBsimsF+tMwjS1hroqw2Gf7aA=";
+    hash = "sha256-vosD0JZYZzzl6Mp+AAxdXVox/7ay4FqnwqE6f1lSw3s=";
   };
 
   postPatch = ''
