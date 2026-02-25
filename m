From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-snap7: 2.0.2 -> 2.1.0
Date: Wed, 25 Feb 2026 14:28:09 +0000
Message-ID: <494050.patch.a619da699be8@nixpkgs.nixlore.dev>
In-Reply-To: <494050@nixpkgs.nixlore.dev>
References: <494050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494050/commits/a619da699be889ee27446acb5d04b3247d413151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-snap7/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
index 96018a9ece2f..ea72b199d063 100644
--- a/pkgs/development/python-modules/python-snap7/default.nix
+++ b/pkgs/development/python-modules/python-snap7/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-snap7";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gijzelaerr";
     repo = "python-snap7";
     tag = version;
-    hash = "sha256-mcdzgR0z2P5inK9Q+ZQhP5H8vZSaPbRCSEnt+wzG+ro=";
+    hash = "sha256-l7nLW7qrIloa6JlQTubXnISljsC7jkdAjye9AAUTDrw=";
   };
 
   prePatch = ''
