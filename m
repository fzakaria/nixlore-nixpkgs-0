From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.aiohomematic: 2026.8.1 -> 2026.8.2
Date: Mon, 10 Aug 2026 20:42:34 +0000
Message-ID: <551262.patch.cb0c966baef8@nixpkgs.nixlore.dev>
In-Reply-To: <551262@nixpkgs.nixlore.dev>
References: <551262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551262/commits/cb0c966baef89e8941b87f45927091db0f3ace4a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2026.8.1...2026.8.2

Changelog: https://github.com/SukramJ/aiohomematic/blob/2026.8.2/changelog.md
---
 pkgs/development/python-modules/aiohomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 84de7878deaf..ef69bb9839a8 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic";
-  version = "2026.8.1";
+  version = "2026.8.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = finalAttrs.version;
-    hash = "sha256-O+6affSwOgIXrIeUmpiKaON6AO6QXVi4zmOuXBnz+3A=";
+    hash = "sha256-5jsIc/1zgDjHBlHtTQv23it+KbmQu3wEyCpWXdXe9ro=";
   };
 
   build-system = [ setuptools ];
