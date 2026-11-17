From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.requests-futures: 1.0.2 -> 1.1.0
Date: Tue, 17 Nov 2026 09:42:21 +0000
Message-ID: <589427.patch.7134305a6dd7@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/7134305a6dd75bdaee0add9d6d400a287cf1d928
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ross/requests-futures/blob/v1.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/requests-futures/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
index ef75e1b2f429..4e6546a48eb9 100644
--- a/pkgs/development/python-modules/requests-futures/default.nix
+++ b/pkgs/development/python-modules/requests-futures/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "requests-futures";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ross";
     repo = "requests-futures";
     tag = "v${version}";
-    hash = "sha256-eUu+M9rPyvc7OaOCCnUvGliK4gicYh6hfB0Jo19Yy1g=";
+    hash = "sha256-CtV8nXTxMz8sQOUm4Hy/rvRdWdP1VseU5QHZkiA9r9c=";
   };
 
   build-system = [ setuptools ];
