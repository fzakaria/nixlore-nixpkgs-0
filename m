From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspnego: 0.12.3 -> 0.12.4
Date: Sat, 28 Nov 2026 08:42:18 +0000
Message-ID: <594501.patch.627b669a6980@nixpkgs.nixlore.dev>
In-Reply-To: <594501@nixpkgs.nixlore.dev>
References: <594501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594501/commits/627b669a69803352acd6f0ecb0c90e38157b537b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jborean93/pyspnego/compare/v0.12.3...v0.12.4

Changelog: https://github.com/jborean93/pyspnego/blob/v0.12.4/CHANGELOG.md
---
 pkgs/development/python-modules/pyspnego/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index 1c6682f6254b..4ccfb000bdc9 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyspnego";
-  version = "0.12.3";
+  version = "0.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "pyspnego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WUxIYAHkDUV6rYkKLB6yAauLuZS19lD7I+24hE5BLaw=";
+    hash = "sha256-8DHU/4IWwYV71vkhESRf5YLz1WEdZktUEcxxOsFjS9g=";
   };
 
   build-system = [ setuptools ];
