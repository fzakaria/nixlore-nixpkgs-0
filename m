From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offpunk: 3.1 -> 3.2
Date: Wed, 22 Jul 2026 09:35:48 +0000
Message-ID: <544486.patch.df098033640f@nixpkgs.nixlore.dev>
In-Reply-To: <544486@nixpkgs.nixlore.dev>
References: <544486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544486/commits/df098033640fe1352fe8244a5574ea9fce15724f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.sr.ht/~lioploum/offpunk/tree/v3.2/item/CHANGELOG
---
 pkgs/by-name/of/offpunk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index 607b7dc92ffa..c35ee205ffc5 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -14,14 +14,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "offpunk";
-  version = "3.1";
+  version = "3.2";
   pyproject = true;
 
   src = fetchFromSourcehut {
     owner = "~lioploum";
     repo = "offpunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RwigItHVNsgq6k3O8YrSMFBaZMJwJSzB6dfnNiYsefY=";
+    hash = "sha256-1S8iftZ34NkhTydnr8RJBWzAMu/uk0MGi14PANWv/lM=";
   };
 
   build-system = with python3Packages; [ hatchling ];
