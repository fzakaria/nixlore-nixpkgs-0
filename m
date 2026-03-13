From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] magic-wormhole: 0.22.0 -> 0.23.0
Date: Fri, 13 Mar 2026 16:14:00 +0000
Message-ID: <499601.patch.47b7585b5b20@nixpkgs.nixlore.dev>
In-Reply-To: <499601@nixpkgs.nixlore.dev>
References: <499601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499601/commits/47b7585b5b20867f390af6ca6706c1f1aaeff210
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/magic-wormhole/magic-wormhole/compare/refs/tags/0.22.0...refs/tags/0.23.0
https://github.com/magic-wormhole/magic-wormhole/blob/refs/tags/0.23.0/NEWS.md
(cherry picked from commit a1ab647b79d6b35e340c9f17c8281a8db1b480ec)
---
 pkgs/development/python-modules/magic-wormhole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
index 2de488116cb1..eccd89730d4a 100644
--- a/pkgs/development/python-modules/magic-wormhole/default.nix
+++ b/pkgs/development/python-modules/magic-wormhole/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "magic-wormhole";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "magic-wormhole";
     repo = "magic-wormhole";
     tag = version;
-    hash = "sha256-22UFwBcpuutFDRPFJAS9MBwoTdIx2xW0DSpR44DJ1lU=";
+    hash = "sha256-knvQwdPfe9uHpSNqaEz4w2LY6LjCPVoUcFG0bhHQl+g=";
   };
 
   postPatch =
