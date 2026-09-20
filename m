From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.esp-pylib: 1.1.4 -> 1.1.5
Date: Sun, 20 Sep 2026 16:23:20 +0000
Message-ID: <565281.patch.9e406afdba70@nixpkgs.nixlore.dev>
In-Reply-To: <565281@nixpkgs.nixlore.dev>
References: <565281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565281/commits/9e406afdba70d263bd4e1f0b5231ded8605e2574
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esp-pylib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esp-pylib/default.nix b/pkgs/development/python-modules/esp-pylib/default.nix
index 10e68bfda25b..0db9a8f014a6 100644
--- a/pkgs/development/python-modules/esp-pylib/default.nix
+++ b/pkgs/development/python-modules/esp-pylib/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "esp-pylib";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esp-pylib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-anos6sLybT6HQXslFpmRl6+0gF1OjrQqe3UAPbgcTYI=";
+    hash = "sha256-omkTO5a8aqAoYqp0W3KaW2P/O8KJYeYZ51uGcOIPQew=";
   };
 
   build-system = [ setuptools ];
