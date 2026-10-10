From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.credsweeper: 1.19.0 -> 1.19.2
Date: Sat, 10 Oct 2026 08:03:39 +0000
Message-ID: <572384.patch.6019efe363b3@nixpkgs.nixlore.dev>
In-Reply-To: <572384@nixpkgs.nixlore.dev>
References: <572384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572384/commits/6019efe363b3553adcf94fef65a9e6d5200094e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.19.0...v1.19.2

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.19.2
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 364cd49269c8..f3b649693f81 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.19.0";
+  version = "1.19.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PJWZYWtj8AZ3u/oDAQAFUJQEavQK67Ph5y20wgnLRis=";
+    hash = "sha256-zhb6kBh/5afrr9bFVCf1BUENdxS2ZwGymw4V30dM+NI=";
   };
 
   build-system = [ hatchling ];
