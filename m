From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.kopf: fix build
Date: Tue, 24 Mar 2026 01:53:34 +0000
Message-ID: <502893.patch.61b8e1f96329@nixpkgs.nixlore.dev>
In-Reply-To: <502893@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893/commits/61b8e1f963294ec35e21ac15d30bd390fe2f445e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kopf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
index 51e42eb0bd91..6597773c5830 100644
--- a/pkgs/development/python-modules/kopf/default.nix
+++ b/pkgs/development/python-modules/kopf/default.nix
@@ -20,6 +20,7 @@
   freezegun,
   certvalidator,
   aresponses,
+  looptime,
 }:
 
 buildPythonPackage rec {
@@ -57,6 +58,7 @@ buildPythonPackage rec {
     freezegun
     certvalidator
     aresponses
+    looptime
   ];
 
   disabledTestPaths = [
