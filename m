From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.shtab: use versionCheckHook
Date: Sat, 15 Aug 2026 16:10:25 +0000
Message-ID: <553026.patch.c6065371e239@nixpkgs.nixlore.dev>
In-Reply-To: <553026@nixpkgs.nixlore.dev>
References: <553026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553026/commits/c6065371e239d91e75f016a5833b379b079c425c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index 213e69894e7b..e6a8548f8a64 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -8,6 +8,7 @@
   pytest-cov-stub,
   setuptools,
   setuptools-scm,
+  versionCheckHook,
   bashInteractive,
   fish,
   zsh,
@@ -36,6 +37,7 @@ buildPythonPackage (finalAttrs: {
     fish
     pytestCheckHook
     pytest-cov-stub
+    versionCheckHook
     zsh
   ];
 
