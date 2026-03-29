From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dynaconf: 3.2.12 -> 3.2.13
Date: Sun, 29 Mar 2026 21:15:10 +0000
Message-ID: <504815.patch.51b7aa15e4b7@nixpkgs.nixlore.dev>
In-Reply-To: <504815@nixpkgs.nixlore.dev>
References: <504815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504815/commits/51b7aa15e4b7f2cd3de38d8c97fde4a5c52d8c55
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd92e37a2bcc281d05192d07b30076122d5b9f86)
---
 pkgs/development/python-modules/dynaconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dynaconf/default.nix b/pkgs/development/python-modules/dynaconf/default.nix
index 362c96457519..1c0636e507e7 100644
--- a/pkgs/development/python-modules/dynaconf/default.nix
+++ b/pkgs/development/python-modules/dynaconf/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "dynaconf";
-  version = "3.2.12";
+  version = "3.2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dynaconf";
     repo = "dynaconf";
     tag = version;
-    hash = "sha256-DtZ4rJ425a7ootpWtMXbezyH215dJwW4HTzvGgAUnsc=";
+    hash = "sha256-3qUGLEQ0x/WTF/M/SEts6v9w1yGYSB6LYEcxKQcbqSk=";
   };
 
   build-system = [ setuptools ];
