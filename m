From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.cron-converter: 1.3.1 -> 2.0.2
Date: Tue, 17 Nov 2026 09:42:55 +0000
Message-ID: <589427.patch.d0b3f01900db@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/d0b3f01900db304ee651f6dc6850211b5131783f
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Sonic0/cron-converter/releases/tag/v2.0.2
---
 pkgs/development/python-modules/cron-converter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cron-converter/default.nix b/pkgs/development/python-modules/cron-converter/default.nix
index 5f0d74307eb9..5dfab3fc3d15 100644
--- a/pkgs/development/python-modules/cron-converter/default.nix
+++ b/pkgs/development/python-modules/cron-converter/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage rec {
   pname = "cron-converter";
-  version = "1.3.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sonic0";
     repo = "cron-converter";
     rev = "v${version}";
-    hash = "sha256-zNDEBckvSwnqBfNyh5Gv7ICOsPaSx2NKl92ZlyDfukw=";
+    hash = "sha256-e5e5UqFu13WfKkRo9v6yFhDCiCi2Vj8U/fKZqFttcHE=";
   };
 
   postPatch = ''
