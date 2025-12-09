From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackup: 0.9.5 -> 0.10.1
Date: Tue, 09 Dec 2025 10:26:31 +0000
Message-ID: <469253.patch.266a44fc1faa@nixpkgs.nixlore.dev>
In-Reply-To: <469253@nixpkgs.nixlore.dev>
References: <469253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469253/commits/266a44fc1faace8ea936b098d162ba8ec27fa44b
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump mackup version

upsteam changeset: https://github.com/lra/mackup/compare/0.9.5...0.10.1
---
 pkgs/by-name/ma/mackup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
index 07db1071d379..b7bc0058abd2 100644
--- a/pkgs/by-name/ma/mackup/package.nix
+++ b/pkgs/by-name/ma/mackup/package.nix
@@ -7,18 +7,18 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "mackup";
-  version = "0.9.5";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lra";
     repo = "mackup";
     rev = "${version}";
-    hash = "sha256-10Q0lb2wiDjD4v2yFBvG3tvy9r+/T/ni4QhHUPyxFO0=";
+    hash = "sha256-tFuIpR8EsTbiuHCb5RS9QPQ3YpnvYOWOBEOI5J9jaSM=";
   };
 
   postPatch = ''
-    substituteInPlace mackup/utils.py \
+    substituteInPlace src/mackup/utils.py \
       --replace-fail '"/usr/bin/pgrep"' '"${lib.getExe' procps "pgrep"}"' \
   '';
 
