From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.std-uritemplate: 2.0.12 -> 2.0.13
Date: Mon, 02 Nov 2026 22:56:47 +0000
Message-ID: <582447.patch.e2d74ba55122@nixpkgs.nixlore.dev>
In-Reply-To: <582447@nixpkgs.nixlore.dev>
References: <582447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582447/commits/e2d74ba55122115a00f62f9212dae302943794e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/std-uritemplate/std-uritemplate/releases/tag/2.0.13
---
 pkgs/development/python-modules/std-uritemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index 026514d70d20..1d3a5248f904 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "std-uritemplate";
-  version = "2.0.12";
+  version = "2.0.13";
   pyproject = true;
 
   src = fetchPypi {
     pname = "std_uritemplate";
     inherit (finalAttrs) version;
-    hash = "sha256-wkXm2caATkNcRfqU7ko8ilfgiu60WvJhEByw1ROWRTQ=";
+    hash = "sha256-rNuN8oCYZXJXKkOId6kKJDE2BCpzeRUtOy4FvWUH+Yk=";
   };
 
   build-system = [ poetry-core ];
