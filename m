From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chex: 0.1.89 -> 0.1.90
Date: Wed, 23 Jul 2025 23:10:37 +0000
Message-ID: <427903.patch.fc9f3a7fd9a9@nixpkgs.nixlore.dev>
In-Reply-To: <427903@nixpkgs.nixlore.dev>
References: <427903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427903/commits/fc9f3a7fd9a9597db54b63bbc0cb33c28a8bd32e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/chex/compare/refs/tags/v0.1.89...refs/tags/v0.1.90

Changelog: https://github.com/google-deepmind/chex/releases/tag/v0.1.90
---
 pkgs/development/python-modules/chex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index 8031710aad91..2318bc14e71e 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "chex";
-  version = "0.1.89";
+  version = "0.1.90";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "chex";
     tag = "v${version}";
-    hash = "sha256-eTEfmbpmwtCuphtOq0iHUT8zGfyQ4/aUorL4FQwcKBw=";
+    hash = "sha256-nZYfkK73p3HpUOMPyqkV4YR3BDGrpdZrl36dmfZt7Bk=";
   };
 
   build-system = [ setuptools ];
