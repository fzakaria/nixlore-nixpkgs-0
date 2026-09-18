From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymisp: 2.5.34.3 -> 2.5.34.4
Date: Fri, 18 Sep 2026 15:21:29 +0000
Message-ID: <564629.patch.95ce09a98c5a@nixpkgs.nixlore.dev>
In-Reply-To: <564629@nixpkgs.nixlore.dev>
References: <564629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564629/commits/95ce09a98c5adb825346132ecaea8e781a8aebb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymisp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymisp/default.nix b/pkgs/development/python-modules/pymisp/default.nix
index dfacfd961c3a..4c09ca522227 100644
--- a/pkgs/development/python-modules/pymisp/default.nix
+++ b/pkgs/development/python-modules/pymisp/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymisp";
-  version = "2.5.34.3";
+  version = "2.5.34.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "MISP";
     repo = "PyMISP";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BHA1rSXdusQC/oFERg2gpxi4zlug7qVQVRdNt8/Dkfg=";
+    hash = "sha256-rKGvzjhpxK60J9MEnv4jJbrmtjvo/sMsqbAXeWpuzQo=";
   };
 
   build-system = [ poetry-core ];
