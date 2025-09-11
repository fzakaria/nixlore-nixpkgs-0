From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asusrouter: 1.20.1 -> 1.21.0
Date: Thu, 11 Sep 2025 19:04:59 +0000
Message-ID: <442141.patch.c75ab0edf125@nixpkgs.nixlore.dev>
In-Reply-To: <442141@nixpkgs.nixlore.dev>
References: <442141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442141/commits/c75ab0edf1259339a4e9aa2ca8bd9be4db4c9d3a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vaskivskyi/asusrouter/compare/1.20.1...1.21.0

Changelog: https://github.com/Vaskivskyi/asusrouter/releases/tag/1.21.0
---
 pkgs/development/python-modules/asusrouter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asusrouter/default.nix b/pkgs/development/python-modules/asusrouter/default.nix
index 37f86cc98454..82a4eb4548b7 100644
--- a/pkgs/development/python-modules/asusrouter/default.nix
+++ b/pkgs/development/python-modules/asusrouter/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "asusrouter";
-  version = "1.20.1";
+  version = "1.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Vaskivskyi";
     repo = "asusrouter";
     tag = version;
-    hash = "sha256-RZdSwLR/7uJICc56lLO0YyFs1ZDzpk/8Ebm3juG+gss=";
+    hash = "sha256-SMQ1jEEMRngl0idWXi7R7KinxR9NnH39vB/itVi7A4A=";
   };
 
   postPatch = ''
