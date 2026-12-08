From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.valetudo-map-parser: 0.3.6 -> 0.3.7
Date: Tue, 08 Dec 2026 21:52:59 +0000
Message-ID: <599588.patch.6907400f206a@nixpkgs.nixlore.dev>
In-Reply-To: <599588@nixpkgs.nixlore.dev>
References: <599588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599588/commits/6907400f206a2d9c5ee156eca92598572b1d5659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/valetudo-map-parser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/valetudo-map-parser/default.nix b/pkgs/development/python-modules/valetudo-map-parser/default.nix
index d76ac96f74c7..cfcc4964f81a 100644
--- a/pkgs/development/python-modules/valetudo-map-parser/default.nix
+++ b/pkgs/development/python-modules/valetudo-map-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "valetudo-map-parser";
-  version = "0.3.6";
+  version = "0.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sca075";
     repo = "Python-package-valetudo-map-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NZlWON+1H+sgYXQmzwj6q8P7O+04+GBah3BiNQk+ZD0=";
+    hash = "sha256-Y7d2wHdvysoVzGjdnF05dlhU936qC33XVSbQBJdWcRI=";
   };
 
   build-system = [ poetry-core ];
