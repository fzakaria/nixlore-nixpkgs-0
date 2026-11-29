From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elementpath: 5.1.1 -> 5.1.4
Date: Sun, 29 Nov 2026 18:47:37 +0000
Message-ID: <595171.patch.a5060e1c01f6@nixpkgs.nixlore.dev>
In-Reply-To: <595171@nixpkgs.nixlore.dev>
References: <595171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595171/commits/a5060e1c01f6399cf2e0f31b2e6f9c873916f623
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elementpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elementpath/default.nix b/pkgs/development/python-modules/elementpath/default.nix
index d0ae92e5bc2d..293455f270f4 100644
--- a/pkgs/development/python-modules/elementpath/default.nix
+++ b/pkgs/development/python-modules/elementpath/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "elementpath";
-  version = "5.1.1";
+  version = "5.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sissaschool";
     repo = "elementpath";
     tag = "v${version}";
-    hash = "sha256-Ngvoq8BugTH8r187S+nUhNX/NRVhhBDX+eVc/zvq08g=";
+    hash = "sha256-07PPYRFRhQZOERoaJw9a70fytitHedbKTp+cpFKY5G0=";
   };
 
   build-system = [ setuptools ];
