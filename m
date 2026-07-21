From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strawberry-graphql-django: 0.86.0 -> 0.86.5
Date: Tue, 21 Jul 2026 00:56:40 +0000
Message-ID: <544026.patch.d00bdef79be1@nixpkgs.nixlore.dev>
In-Reply-To: <544026@nixpkgs.nixlore.dev>
References: <544026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544026/commits/d00bdef79be1c7b729be994396816929dd1b3a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strawberry-graphql-django/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql-django/default.nix b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
index 54a467314af6..305a82c01bd8 100644
--- a/pkgs/development/python-modules/strawberry-graphql-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-graphql-django";
-  version = "0.86.0";
+  version = "0.86.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = version;
-    hash = "sha256-pWhYJsfUxfK8FH9jSPWhd2P89AVYM5Z3wA2OlU6XLRo=";
+    hash = "sha256-eksnTz6o9bj6LcmflwVEnnBkjLj3GyNG9NAX/IietmI=";
   };
 
   postPatch = ''
