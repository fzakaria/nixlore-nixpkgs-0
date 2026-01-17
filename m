From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: 0.15.3 -> 0.15.3-unstable-2026-02-10
Date: Sat, 17 Jan 2026 14:54:44 +0000
Message-ID: <481047.patch.d8155fdd23b3@nixpkgs.nixlore.dev>
In-Reply-To: <481047@nixpkgs.nixlore.dev>
References: <481047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481047/commits/d8155fdd23b377e988b5b1eac62c760901d04099
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mautrix/telegram/compare/v0.15.3...e8114ff5ad642446162618e9453d2195e9480e05
---
 pkgs/servers/mautrix-telegram/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 4528136f0fc0..7086f61f06f7 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -23,15 +23,15 @@ let
     };
   };
 in
-python.pkgs.buildPythonPackage rec {
+python.pkgs.buildPythonPackage {
   pname = "mautrix-telegram";
-  version = "0.15.3";
+  version = "0.15.3-unstable-2026-02-10";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
-    tag = "v${version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    rev = "e8114ff5ad642446162618e9453d2195e9480e05";
+    hash = "sha256-NDGPHDEqQ+/UTP+s5M6xFF5Wj/AWs8cx74CnvghL8to=";
   };
 
   format = "setuptools";
@@ -73,6 +73,7 @@ python.pkgs.buildPythonPackage rec {
         python-olm
         pycryptodome
         unpaddedbase64
+        base58
       ]
     );
 
