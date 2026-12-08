From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] python3Packages.pyemby: 1.10 -> 1.11
Date: Tue, 08 Dec 2026 00:27:04 +0000
Message-ID: <599026.patch.fa4ff86b01b5@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/fa4ff86b01b574756f4eaa819569dc1a38f8785d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mezz64/pyemby/compare/1.10...1.11
---
 pkgs/development/python-modules/pyemby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyemby/default.nix b/pkgs/development/python-modules/pyemby/default.nix
index 9d3e347450a8..419d63a56d9b 100644
--- a/pkgs/development/python-modules/pyemby/default.nix
+++ b/pkgs/development/python-modules/pyemby/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyemby";
-  version = "1.10";
+  version = "1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mezz64";
     repo = "pyemby";
     tag = version;
-    hash = "sha256-+A/SNMCUqo9TwWsQXwOKJCqmYhbilIdHYazLNQY+NkU=";
+    hash = "sha256-zKqeJwQ/MG5TzZ0WzYSRsSlFd5u0R0sAQmSEi5x+BNE=";
   };
 
   build-system = [ setuptools ];
