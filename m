From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coconut: add missing dependency
Date: Thu, 19 Mar 2026 01:27:46 +0000
Message-ID: <501193.patch.8d942f5f0335@nixpkgs.nixlore.dev>
In-Reply-To: <501193@nixpkgs.nixlore.dev>
References: <501193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501193/commits/8d942f5f033500485ab102312c559a7fbb6c5dd5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coconut/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
index 9c4ec711bd56..8f0e5c129ab4 100644
--- a/pkgs/development/python-modules/coconut/default.nix
+++ b/pkgs/development/python-modules/coconut/default.nix
@@ -14,6 +14,7 @@
   prompt-toolkit,
   setuptools,
   tkinter,
+  tstr,
   watchdog,
 }:
 
@@ -42,6 +43,7 @@ buildPythonPackage rec {
     pygments
     prompt-toolkit
     setuptools
+    tstr
     watchdog
   ];
 
