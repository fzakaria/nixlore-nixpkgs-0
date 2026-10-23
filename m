From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dotwiz: 0.4.0 -> 0.5.0
Date: Fri, 23 Oct 2026 11:11:57 +0000
Message-ID: <577765.patch.4508bb93c357@nixpkgs.nixlore.dev>
In-Reply-To: <577765@nixpkgs.nixlore.dev>
References: <577765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577765/commits/4508bb93c3578ea3085c02960027cc4aa0c1235b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dotwiz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dotwiz/default.nix b/pkgs/development/python-modules/dotwiz/default.nix
index f48073117402..b71a8ffce6e8 100644
--- a/pkgs/development/python-modules/dotwiz/default.nix
+++ b/pkgs/development/python-modules/dotwiz/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "dotwiz";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rnag";
     repo = "dotwiz";
     tag = "v${version}";
-    hash = "sha256-ABmkwpJ40JceNJieW5bhg0gqWNrR6Wxj84nLCjKU11A=";
+    hash = "sha256-xeSACgyo670GJ40uOKFc9GnDZ1YY2wnBJAR16n1dr5E=";
   };
 
   build-system = [ setuptools ];
