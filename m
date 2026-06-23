From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.pytest-describe: 3.1.0 -> 3.2.0
Date: Tue, 23 Jun 2026 11:45:31 +0000
Message-ID: <534560.patch.81edfa0080b8@nixpkgs.nixlore.dev>
In-Reply-To: <534560@nixpkgs.nixlore.dev>
References: <534560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534560/commits/81edfa0080b857e81a8d09ab18381df58aec4eb0
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytest-dev/pytest-describe/releases/tag/3.2.0
---
 pkgs/development/python-modules/pytest-describe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-describe/default.nix b/pkgs/development/python-modules/pytest-describe/default.nix
index 3c88f2f6f66b..fcbfbd3f4be0 100644
--- a/pkgs/development/python-modules/pytest-describe/default.nix
+++ b/pkgs/development/python-modules/pytest-describe/default.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "pytest-describe";
-  version = "3.1.0";
+  version = "3.2.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -25,7 +25,7 @@ buildPythonPackage {
     owner = "pytest-dev";
     repo = "pytest-describe";
     tag = version;
-    hash = "sha256-ygrZwd1cO9arekdzqn5Axjz4i9Q0QKFA/OS6QSIvP9Y=";
+    hash = "sha256-nvTINE3QtV2pCKD/aixYDSO2ryW1uYDv55FLOMP7Vlc=";
   };
 
   postPatch = ''
