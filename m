From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hakuin: fix build
Date: Mon, 23 Mar 2026 05:56:45 +0000
Message-ID: <502420.patch.16b80d3b1092@nixpkgs.nixlore.dev>
In-Reply-To: <502420@nixpkgs.nixlore.dev>
References: <502420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502420/commits/16b80d3b1092ff145e2a2ca2faf51aab0bb5b545
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hakuin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hakuin/default.nix b/pkgs/development/python-modules/hakuin/default.nix
index 76e32ddec27a..ffe2bd5358d8 100644
--- a/pkgs/development/python-modules/hakuin/default.nix
+++ b/pkgs/development/python-modules/hakuin/default.nix
@@ -6,6 +6,7 @@
   hatchling,
   jinja2,
   nltk,
+  sqlglot,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,7 @@ buildPythonPackage rec {
     aiohttp
     jinja2
     nltk
+    sqlglot
   ];
 
   # Module has no test
