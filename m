From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.devito: 4.8.21 -> 4.8.22
Date: Mon, 22 Jun 2026 21:34:50 +0000
Message-ID: <534390.patch.bd036deae89e@nixpkgs.nixlore.dev>
In-Reply-To: <534390@nixpkgs.nixlore.dev>
References: <534390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534390/commits/bd036deae89eac166f6ba3372c57a349e90b27e1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/devitocodes/devito/compare/v4.8.21...v4.8.22

Changelog: https://github.com/devitocodes/devito/releases/tag/v4.8.22
---
 pkgs/development/python-modules/devito/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
index 06894f3f1dd5..5c22a8db1300 100644
--- a/pkgs/development/python-modules/devito/default.nix
+++ b/pkgs/development/python-modules/devito/default.nix
@@ -32,14 +32,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devito";
-  version = "4.8.21";
+  version = "4.8.22";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "devitocodes";
     repo = "devito";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nD1bUFv24lnonajUG6m5yhGUAC0pVtSKTX69JwSt69E=";
+    hash = "sha256-7bHMMZKm+n+wSVGUSSoYQjXklxzdTeyCkjMuK0Z8qTI=";
   };
 
   patches = [
