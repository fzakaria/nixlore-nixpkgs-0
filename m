From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oath: 1.4.4 -> 1.4.5
Date: Tue, 14 Jul 2026 05:51:46 +0000
Message-ID: <541701.patch.c2e3e89005c9@nixpkgs.nixlore.dev>
In-Reply-To: <541701@nixpkgs.nixlore.dev>
References: <541701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541701/commits/c2e3e89005c96bd5079fba7e6fa63fd2be913f1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oath/default.nix b/pkgs/development/python-modules/oath/default.nix
index fc245e0b94f2..7a386c4c640c 100644
--- a/pkgs/development/python-modules/oath/default.nix
+++ b/pkgs/development/python-modules/oath/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "oath";
-  version = "1.4.4";
+  version = "1.4.5";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vWsg0g8sTj9TUj7pACEdynWu7KcvT1qf2NyswXX+HAs=";
+    hash = "sha256-DFxT7SW1LvYh18CPNZwhIH/i42qJ34s80m+1S0/2E7g=";
   };
   nativeCheckInputs = [ pytestCheckHook ];
 
