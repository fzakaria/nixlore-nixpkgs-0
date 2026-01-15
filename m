From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.roman-numerals-py: 3.1.0 -> 4.1.0
Date: Thu, 15 Jan 2026 13:34:18 +0000
Message-ID: <480374.patch.6c781654ab63@nixpkgs.nixlore.dev>
In-Reply-To: <480374@nixpkgs.nixlore.dev>
References: <480374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480374/commits/6c781654ab63715bd29106c2fee5e366e7cf5c51
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/roman-numerals-py/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/roman-numerals-py/default.nix b/pkgs/development/python-modules/roman-numerals-py/default.nix
index 7324a776a861..1b54a955e60b 100644
--- a/pkgs/development/python-modules/roman-numerals-py/default.nix
+++ b/pkgs/development/python-modules/roman-numerals-py/default.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   flit-core,
   pytestCheckHook,
-  sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "roman-numerals-py";
-  version = "3.1.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AA-Turner";
     repo = "roman-numerals";
     tag = "v${version}";
-    hash = "sha256-YLF09jYwXq48iMvmqbj/cocYJPp7RsCXzbN0DV9gpis=";
+    hash = "sha256-v+aPIcsggjRJ3l6Xfw97b3zcqpyWNY4XWy2+5aWyitY=";
   };
 
   postPatch = ''
