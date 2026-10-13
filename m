From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: 2.8.3.post1 -> 2.8.3.post2
Date: Tue, 13 Oct 2026 12:52:33 +0000
Message-ID: <573590.patch.df3cd7eb9024@nixpkgs.nixlore.dev>
In-Reply-To: <573590@nixpkgs.nixlore.dev>
References: <573590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573590/commits/df3cd7eb902482450e1730d9065a260b1c61582d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/flash-attention/compare/v2.8.3.post1...v2.8.3.post2

Changelog: https://github.com/Dao-AILab/flash-attention/releases/tag/v2.8.3.post2
---
 pkgs/development/python-modules/flash-attn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index 60ff02175341..501b504d7e22 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -27,7 +27,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flash-attn";
-  version = "2.8.3.post1";
+  version = "2.8.3.post2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "flash-attention";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-IgK517JorAf9ERcimusF20HgnuETBNKgnGaOxWBuV/M=";
+    hash = "sha256-bMFvcVpOMSM0YrU7pmtwNWDubhdbWVqiu9DsPF3J1Hg=";
   };
 
   # Avoid that MAX_JOBS could be ignored with future updates
