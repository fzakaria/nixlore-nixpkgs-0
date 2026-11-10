From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.0 -> 0.1.1
Date: Tue, 10 Nov 2026 23:08:29 +0000
Message-ID: <586452.patch.ee77df77e171@nixpkgs.nixlore.dev>
In-Reply-To: <586452@nixpkgs.nixlore.dev>
References: <586452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586452/commits/ee77df77e171ce394ff91adc176e5e1d34b6bf25
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zensical/zensical/compare/v0.1.0...v0.1.1

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.1
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 2b02151e6e4f..67a65bb7a0bd 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -20,19 +20,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dhNQe6fnKeEN/8LmMWWAP6dyFsB5iUKLdsYKQiyP5Go=";
+    hash = "sha256-ssdnmg1bvRxcNfjKCleKDA4XOuOru1nLuVVX+B5qMls=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-sVAWbIii0f+murNRcEy7w/+BR7/mrjqBhMop7DYdmmM=";
+    hash = "sha256-bse528U80zjZSXcGNpzJtJGlujCFhpPiBTcJ/vzoneg=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -42,13 +42,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.41";
+    version = "0.0.42";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-pgygAqMMRQckjFmfEhG3p6YHcQUGs1M7drEMvSEbt24=";
+      hash = "sha256-FAdE3QH1WXAIQpt/yQ+d4lxxpNJdqemDqBcOcv5y3JA=";
     };
     build-system = [ hatchling ];
   });
