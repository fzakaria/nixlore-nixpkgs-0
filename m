From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.aiohasupervisor: 0.8.1 -> 0.11.0
Date: Thu, 03 Dec 2026 01:24:29 +0000
Message-ID: <596878.patch.082133bc9c15@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/082133bc9c150a47993c84f030128f55c1b0c8aa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-supervisor-client/compare/0.8.1...0.11.0

Changelog: https://github.com/home-assistant-libs/python-supervisor-client/releases/tag/0.11.0
---
 pkgs/development/python-modules/aiohasupervisor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
index 8ef98119b056..1778776f8bc1 100644
--- a/pkgs/development/python-modules/aiohasupervisor/default.nix
+++ b/pkgs/development/python-modules/aiohasupervisor/default.nix
@@ -17,19 +17,19 @@
 
 buildPythonPackage rec {
   pname = "aiohasupervisor";
-  version = "0.8.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "python-supervisor-client";
     tag = version;
-    hash = "sha256-i6OyDuC+463DbMmTskrXp24ecftRwrQycsQEh9nRmpo=";
+    hash = "sha256-mmKmqwH2RIS8hZHGc7VxIRZ8ZV9aRrJ1h8UZlvDfNPk=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=68.0,<84.1" "setuptools"
+      --replace-fail "setuptools>=68.0,<84.3" "setuptools"
   '';
 
   nativeBuildInputs = [
