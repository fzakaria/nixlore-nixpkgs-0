From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/99] python3Packages.injector: 0.21.0 -> 0.22.0
Date: Tue, 23 Sep 2025 10:22:18 +0000
Message-ID: <445493.patch.ae4a1d803948@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/ae4a1d803948dcd68784ba3607846a8019b29e70
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/injector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/injector/default.nix b/pkgs/development/python-modules/injector/default.nix
index 499c40918bad..f696c4e77a7f 100644
--- a/pkgs/development/python-modules/injector/default.nix
+++ b/pkgs/development/python-modules/injector/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "injector";
-  version = "0.21.0";
+  version = "0.22.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "python-injector";
     repo = "injector";
     tag = version;
-    hash = "sha256-5O4vJSXfYNTrUzmv5XuT9pSUndNSvTZTxfVwiAd+0ck=";
+    hash = "sha256-FRO/stQDTa4W1f6mLPDCJslYFfIvgS0EgoEhuh0rxwA=";
   };
 
   propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ typing-extensions ];
