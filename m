From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.wheel: fix outdated hash
Date: Mon, 21 Jul 2025 21:10:20 +0000
Message-ID: <427251.patch.abd60a14624c@nixpkgs.nixlore.dev>
In-Reply-To: <427251@nixpkgs.nixlore.dev>
References: <427251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427251/commits/abd60a14624c09f7e99a6cc607fc79aa188d6414
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash wasn't updated when the version was updated in b2fc3a5923ff2
---
 pkgs/development/python-modules/wheel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
index ffed1c4a18e0..1bc96ff57b58 100644
--- a/pkgs/development/python-modules/wheel/default.nix
+++ b/pkgs/development/python-modules/wheel/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "pypa";
     repo = "wheel";
     tag = version;
-    hash = "sha256-tgueGEWByS5owdA5rhXGn3qh1Vtf0HGYC6+BHfrnGAs=";
+    hash = "sha256-iyGfGr3pLVZSEIHetjsPbIIXkuXrmIPiSqqOw31l9Qw=";
   };
 
   nativeBuildInputs = [ flit-core ];
