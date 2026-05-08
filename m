From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dparse: 0.6.4 -> 0.6.4.dev42
Date: Fri, 08 May 2026 06:07:52 +0000
Message-ID: <517938.patch.c9046d900a0a@nixpkgs.nixlore.dev>
In-Reply-To: <517938@nixpkgs.nixlore.dev>
References: <517938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517938/commits/c9046d900a0a59906083350f7e670fefa319e9b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dparse/default.nix b/pkgs/development/python-modules/dparse/default.nix
index e8f663ebc3af..8a19a47cb4e6 100644
--- a/pkgs/development/python-modules/dparse/default.nix
+++ b/pkgs/development/python-modules/dparse/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "dparse";
-  version = "0.6.4";
+  version = "0.6.4.dev42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyupio";
     repo = "dparse";
     tag = version;
-    hash = "sha256-LnsmJtWLjV3xoSjacfR9sUwPlOjQTRBWirJVtIJSE8A=";
+    hash = "sha256-9xX9OYIRyDU2d/gk2e4lDwgMbjGd2QMAk3OllhtPw38=";
   };
 
   build-system = [ hatchling ];
