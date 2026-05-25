From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.veryprettytable: add pythonImportsCheck
Date: Mon, 25 May 2026 19:35:39 +0000
Message-ID: <524161.patch.0bfaeeec1704@nixpkgs.nixlore.dev>
In-Reply-To: <524161@nixpkgs.nixlore.dev>
References: <524161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524161/commits/0bfaeeec170446a2d93f0d833c08a3baf31c798c
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/veryprettytable/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/veryprettytable/default.nix b/pkgs/development/python-modules/veryprettytable/default.nix
index 194f41e432cd..ddfcf2ea545d 100644
--- a/pkgs/development/python-modules/veryprettytable/default.nix
+++ b/pkgs/development/python-modules/veryprettytable/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage (finalAttrs: {
     colorama
   ];
 
+  pythonImportsCheck = [ "veryprettytable" ];
+
   meta = {
     description = "Simple Python library for easily displaying tabular data in a visually appealing ASCII table format";
     homepage = "https://github.com/smeggingsmegger/VeryPrettyTable";
