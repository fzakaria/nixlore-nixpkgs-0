From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] coconut: add missing dependency
Date: Thu, 16 Apr 2026 08:19:57 +0000
Message-ID: <510525.patch.a2d56a232311@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/a2d56a232311526608cdcc305be395dd68564144
X-GitHub-Login: aiwao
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
 
