From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyln-proto: 26.06.9 -> 26.06.10
Date: Sun, 15 Nov 2026 02:37:36 +0000
Message-ID: <588446.patch.b4550da1f896@nixpkgs.nixlore.dev>
In-Reply-To: <588446@nixpkgs.nixlore.dev>
References: <588446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588446/commits/b4550da1f896c2d6ccf256da5762060d6c054810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyln-proto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyln-proto/default.nix b/pkgs/development/python-modules/pyln-proto/default.nix
index f72ae85c2399..11aa16977ab8 100644
--- a/pkgs/development/python-modules/pyln-proto/default.nix
+++ b/pkgs/development/python-modules/pyln-proto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyln-proto";
-  version = "26.06.9";
+  version = "26.06.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ElementsProject";
     repo = "lightning";
     tag = "v${version}";
-    hash = "sha256-RhCe8m0/1ge0r6pNa3oQENg2wu8UvRtERqX5QJsHQjo=";
+    hash = "sha256-NMy7nr2xfP7JX2QY/zYvnxWQYtyhcb2uvqGljyTgYjM=";
   };
 
   postUnpack = ''
