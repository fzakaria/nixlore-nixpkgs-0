From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.dom-toml: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:40 +0000
Message-ID: <591501.patch.db3521d9e634@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/db3521d9e634a9e5aee3e63489e05491bd64683d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dom-toml/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
index ab9406d6c45a..fa4a19b6ec56 100644
--- a/pkgs/development/python-modules/dom-toml/default.nix
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -4,9 +4,7 @@
   buildPythonPackage,
   domdf-python-tools,
   fetchFromGitHub,
-  flit-core,
-  pytestCheckHook,
-  setuptools,
+  flit-core_3,
   tomli-w,
 }:
 
@@ -22,7 +20,7 @@ buildPythonPackage rec {
     hash = "sha256-ukRnQecbgZBdTHhyEBIoHUwGTwQVJxo+u7Dqg4Kjvsw=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [ domdf-python-tools ];
 
