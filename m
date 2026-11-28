From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fsutil: 0.18.0 -> 0.19.0
Date: Sat, 28 Nov 2026 09:12:26 +0000
Message-ID: <594514.patch.33bf638f9b0c@nixpkgs.nixlore.dev>
In-Reply-To: <594514@nixpkgs.nixlore.dev>
References: <594514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594514/commits/33bf638f9b0c197546c48b7a137bb94c7239c0d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabiocaccamo/python-fsutil/compare/0.18.0...0.19.0

Changelog: https://github.com/fabiocaccamo/python-fsutil/blob/0.19.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-fsutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-fsutil/default.nix b/pkgs/development/python-modules/python-fsutil/default.nix
index 678d653df405..b807d567ebed 100644
--- a/pkgs/development/python-modules/python-fsutil/default.nix
+++ b/pkgs/development/python-modules/python-fsutil/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-fsutil";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-fsutil";
     tag = finalAttrs.version;
-    hash = "sha256-i8kHB8kKS9pvBazztUBvn0MVLWkhP+q3V0qizW8BRo8=";
+    hash = "sha256-3d4q9w38B3fNLx6UslpaYOhU4dzcDLUDtaqIui+5EbE=";
   };
 
   build-system = [ setuptools ];
