From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsh: set license
Date: Mon, 04 May 2026 09:42:41 +0000
Message-ID: <516407.patch.90c1be3ee6da@nixpkgs.nixlore.dev>
In-Reply-To: <516407@nixpkgs.nixlore.dev>
References: <516407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516407/commits/90c1be3ee6daf29de9c079da7b2ee2ec4ada60df
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/beanshell/beanshell/blob/master/LICENSE
---
 pkgs/by-name/bs/bsh/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bsh/package.nix b/pkgs/by-name/bs/bsh/package.nix
index 37b75963ea4f..8ea7c2037e18 100644
--- a/pkgs/by-name/bs/bsh/package.nix
+++ b/pkgs/by-name/bs/bsh/package.nix
@@ -1,4 +1,7 @@
-{ fetchurl }:
+{
+  lib,
+  fetchurl,
+}:
 
 fetchurl (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}.jar";
@@ -6,4 +9,7 @@ fetchurl (finalAttrs: {
   version = "2.1.1";
   url = "https://github.com/beanshell/beanshell/releases/download/${finalAttrs.version}/bsh-${finalAttrs.version}.jar";
   hash = "sha256-cRksu+Seeiac/LoF3Fy5WcM7myba/NYmbKMoi0YfhqM=";
+  meta = {
+    license = lib.licenses.asl20;
+  };
 })
