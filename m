From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codexbar: 0.76.0 -> 0.85.0
Date: Sun, 01 Nov 2026 00:44:54 +0000
Message-ID: <581605.patch.5517234ba614@nixpkgs.nixlore.dev>
In-Reply-To: <581605@nixpkgs.nixlore.dev>
References: <581605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581605/commits/5517234ba6149c4ee63cd512fb194e30911c7a64
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/steipete/CodexBar/blob/v0.85.0/CHANGELOG.md

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/co/codexbar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index bb84ae02ee6c..2b898363cf08 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -19,7 +19,7 @@
 
 let
   pname = "codexbar";
-  version = "0.76.0";
+  version = "0.85.0";
 
   passthru.updateScript = writeShellScript "update-codexbar" ''
     set -euo pipefail
@@ -54,7 +54,7 @@ if stdenvNoCC.hostPlatform.isDarwin then
 
     src = fetchurl {
       url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
-      hash = "sha256-abKC78odg8FNhK1nzsW55PmM/qHORuAO+QJ5LsWCp6Q=";
+      hash = "sha256-haVVuXsdmN1Dr0rhtTy0DkCq7xF4J6S+5V56FQVniug=";
     };
 
     sourceRoot = ".";
@@ -88,12 +88,12 @@ else
       owner = "steipete";
       repo = "CodexBar";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-8zRvGTtxMxzz3Pkj4FWtJWAIAPV3auCKxaWC9ITqwhI=";
+      hash = "sha256-2v/sHIRMg13E3gUvGdCcqZnuYXDm2JVat+hcCBnvQok=";
     };
 
     swiftpmDeps = fetchSwiftPMDeps {
       inherit (finalAttrs) pname version src;
-      hash = "sha256-VqleMLzhrt/1zNcx29YpRx1746zJJScW6Wnx3B+xors=";
+      hash = "sha256-2otVZ3y+ZM0pSaeesp3SeWLTJPEzR1R79S9LydB76UU=";
     };
 
     postPatch = ''
