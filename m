From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.lxmf: 1.2.1 -> 1.3.0
Date: Sat, 07 Nov 2026 17:49:51 +0000
Message-ID: <584607.patch.95a142389719@nixpkgs.nixlore.dev>
In-Reply-To: <584607@nixpkgs.nixlore.dev>
References: <584607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584607/commits/95a14238971900fe39f967fb222e2af0d1d7c223
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/markqvist/LXMF/releases/tag/1.3.0
---
 pkgs/development/python-modules/lxmf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index b4d15cdd6533..27fa254cdf1d 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxmf";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "lxmf";
-    hash = "sha256-rLFVEGZAbel8aqyqOM9RITG2AWfbWrV4elJdHSWGswQ=";
+    hash = "sha256-WEdTSn5pdoQl4C/xWQlrrzhayZwJGdp56e0BAOj0aBQ=";
   };
 
   build-system = [ setuptools ];
