From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: 2.8.3 -> 2.8.3.post1
Date: Thu, 11 Jun 2026 18:16:51 +0000
Message-ID: <530811.patch.2375a957d3ae@nixpkgs.nixlore.dev>
In-Reply-To: <530811@nixpkgs.nixlore.dev>
References: <530811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530811/commits/2375a957d3aea5527c9002f4651aa60d62409292
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/flash-attention/compare/v2.8.3...v2.8.3.post1

Changelog: https://github.com/Dao-AILab/flash-attention/releases/tag/v2.8.3.post1
---
 pkgs/development/python-modules/flash-attn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index d16fec72d130..c2c7f85ad870 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -31,7 +31,7 @@ let
 
   self = buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     pname = "flash-attention";
-    version = "2.8.3";
+    version = "2.8.3.post1";
     pyproject = true;
     __structuredAttrs = true;
 
@@ -40,7 +40,7 @@ let
       repo = "flash-attention";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-6I1O4E5K5IdbpzrXFHK06QVcOE8zuVkFE338ffk6N8M=";
+      hash = "sha256-IgK517JorAf9ERcimusF20HgnuETBNKgnGaOxWBuV/M=";
     };
 
     patches = [
