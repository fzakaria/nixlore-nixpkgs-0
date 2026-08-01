From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyliebherrhomeapi: 0.4.1 -> 0.5.1
Date: Sat, 01 Aug 2026 16:47:03 +0000
Message-ID: <548132.patch.18580b4cdffc@nixpkgs.nixlore.dev>
In-Reply-To: <548132@nixpkgs.nixlore.dev>
References: <548132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548132/commits/18580b4cdffcf311accd1a1b0ee45e2abc59aabc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyliebherrhomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyliebherrhomeapi/default.nix b/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
index 77071a755866..736ea78decde 100644
--- a/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
+++ b/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyliebherrhomeapi";
-  version = "0.4.1";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pyliebherrhomeapi";
     tag = finalAttrs.version;
-    hash = "sha256-f0+2gqNLeyLP6rOAWay+T04ry21SPA79pm+prG7kJtc=";
+    hash = "sha256-j6hdzgGMG3A2WS6nScUC65buRuhDjiNLz57Dv5hBAOs=";
   };
 
   build-system = [ setuptools ];
