From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyshacl: 0.40.1 -> 0.40.2
Date: Fri, 30 Oct 2026 09:06:40 +0000
Message-ID: <580882.patch.356e48a9585b@nixpkgs.nixlore.dev>
In-Reply-To: <580882@nixpkgs.nixlore.dev>
References: <580882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580882/commits/356e48a9585bbaef044b5236955f3bc36569b2f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rdflib/pyshacl/compare/v0.40.1...v0.40.2

Changelog: https://github.com/rdflib/pyshacl/blob/refs/tags/v0.40.2/CHANGELOG.md
---
 pkgs/development/python-modules/pyshacl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyshacl/default.nix b/pkgs/development/python-modules/pyshacl/default.nix
index df2325fbaef9..5ef63fcb6717 100644
--- a/pkgs/development/python-modules/pyshacl/default.nix
+++ b/pkgs/development/python-modules/pyshacl/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyshacl";
-  version = "0.40.1";
+  version = "0.40.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     owner = "rdflib";
     repo = "pyshacl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wShpDfxHAW057NnWZSo74QjJh8xXEVgZxPqrdqoX08w=";
+    hash = "sha256-QR6BN8Z49qz03CV4luIwxph9u731Dg7JDvpjASr6MDg=";
   };
 
   build-system = [ poetry-core ];
