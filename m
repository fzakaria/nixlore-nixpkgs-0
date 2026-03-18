From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.packvers: 22.0 -> 21.5
Date: Wed, 18 Mar 2026 00:34:37 +0000
Message-ID: <500871.patch.fe1128137d3e@nixpkgs.nixlore.dev>
In-Reply-To: <500871@nixpkgs.nixlore.dev>
References: <500871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500871/commits/fe1128137d3eef3798399c254e66cc10c54ad01a
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

packvers is a fork of pypa/packaging and packvers work resides under `main2` branch
which only has upto 21.5. (This can be confirmed on pypi having only 21.5 at the time commiting this)
---
 pkgs/development/python-modules/packvers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/packvers/default.nix b/pkgs/development/python-modules/packvers/default.nix
index 82890f16474f..e8a3d2ed6f61 100644
--- a/pkgs/development/python-modules/packvers/default.nix
+++ b/pkgs/development/python-modules/packvers/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "packvers";
-  version = "22.0";
+  version = "21.5";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "packvers";
     tag = version;
-    hash = "sha256-19jCW3BK6XIcukDsFd1jERc2+g8Hcs/gdm3+dBzQS14=";
+    hash = "sha256-nCSYL0g7mXi9pGFt24pOXbmmYsaRuB+rRZrygf8DTLE=";
   };
 
   build-system = [ setuptools ];
